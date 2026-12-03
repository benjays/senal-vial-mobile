import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:path_provider/path_provider.dart';

import '../models/estado_conservacion.dart';
import '../models/inspeccion.dart';

class InspeccionRepository {
  InspeccionRepository({FirebaseFirestore? db})
      : _db = db ?? FirebaseFirestore.instance;
  final FirebaseFirestore _db;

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

  /// Copia la foto a la carpeta privada de la app:
  /// <documentos de la app>/inspecciones/<senaleticaId>/<inspeccionId>.jpg
  Future<String> _guardarFotoLocal(
      File foto, String senaleticaId, String inspeccionId) async {
    final base = await getApplicationDocumentsDirectory();
    final dir = Directory('${base.path}/inspecciones/$senaleticaId');
    await dir.create(recursive: true);
    final destino = '${dir.path}/$inspeccionId.jpg';
    await foto.copy(destino);
    return destino;
  }

  /// Guarda la foto en el dispositivo y luego inspección + estado actual en una
  /// transacción (falla si no hay red, así no se informa éxito falso).
  /// Si la transacción falla, se elimina la copia local para no dejar huérfanos.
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
    if (foto != null) {
      fotoPath = await _guardarFotoLocal(foto, senaleticaId, ref.id);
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
      fotoAlmacenamiento: fotoPath == null ? null : 'dispositivo',
    );

    try {
      await _db.runTransaction((tx) async {
        tx.set(ref, insp.toMap());
        tx.update(_db.collection('senaleticas').doc(senaleticaId),
            {'estadoActual': estado.name});
      }).timeout(_timeout);
    } catch (_) {
      if (fotoPath != null) {
        try {
          await File(fotoPath).delete();
        } catch (_) {}
      }
      rethrow;
    }
    return insp;
  }
}
