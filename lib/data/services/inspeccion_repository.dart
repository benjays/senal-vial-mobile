import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';

import '../models/estado_conservacion.dart';
import '../models/inspeccion.dart';

class InspeccionRepository {
  InspeccionRepository({FirebaseFirestore? db, FirebaseStorage? storage})
      : _db = db ?? FirebaseFirestore.instance,
        _storage = storage ?? FirebaseStorage.instance;
  final FirebaseFirestore _db;
  final FirebaseStorage _storage;

  static const _timeout = Duration(seconds: 20);

  /// Historial de una señalética, de la más reciente a la más antigua (RF-45).
  /// Requiere índice compuesto (senaleticaId ASC, fechaHora DESC): ver firestore.indexes.json
  Future<List<Inspeccion>> historial(String senaleticaId) async {
    final snap = await _db
        .collection('inspecciones')
        .where('senaleticaId', isEqualTo: senaleticaId)
        .orderBy('fechaHora', descending: true)
        .get()
        .timeout(_timeout);
    return snap.docs.map(Inspeccion.fromDoc).toList();
  }

  /// Guarda foto en Storage y luego inspección + estado actual en una
  /// transacción (falla si no hay red, así no se informa éxito falso).
  Future<Inspeccion> guardar({
    required String senaleticaId,
    required String tecnicoUid,
    required String tecnicoEmail,
    required EstadoConservacion estado,
    required String observacion,
    required String recomendacion,
    File? foto,
  }) async {
    final ref = _db.collection('inspecciones').doc(); // ID estable
    String? fotoPath;
    String? fotoUrl;

    if (foto != null) {
      fotoPath = 'inspecciones/$senaleticaId/${ref.id}.jpg';
      final sref = _storage.ref(fotoPath);
      await sref
          .putFile(
            foto,
            SettableMetadata(contentType: 'image/jpeg', customMetadata: {
              'senaleticaId': senaleticaId,
              'inspeccionId': ref.id,
              'tecnicoUid': tecnicoUid,
            }),
          )
          .timeout(const Duration(seconds: 60));
      fotoUrl = await sref.getDownloadURL().timeout(_timeout);
    }

    final insp = Inspeccion(
      id: ref.id,
      senaleticaId: senaleticaId,
      tecnicoUid: tecnicoUid,
      tecnicoEmail: tecnicoEmail,
      fechaHora: DateTime.now(),
      estadoConservacion: estado,
      observacion: observacion.trim(),
      recomendacion: recomendacion.trim(),
      fotoPath: fotoPath,
      fotoUrl: fotoUrl,
    );

    await _db.runTransaction((tx) async {
      tx.set(ref, insp.toMap());
      tx.update(_db.collection('senaleticas').doc(senaleticaId),
          {'estadoActual': estado.name});
    }).timeout(_timeout);
    return insp;
  }
}
