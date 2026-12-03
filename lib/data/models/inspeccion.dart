import 'package:cloud_firestore/cloud_firestore.dart';

import 'estado_conservacion.dart';

class Inspeccion {
  Inspeccion({
    required this.id,
    required this.senaleticaId,
    required this.tecnicoUid,
    required this.tecnicoEmail,
    required this.fechaHora,
    required this.estadoConservacion,
    required this.observacion,
    this.recomendacion = '',
    this.fotoPath,
    this.fotoAlmacenamiento,
  });

  final String id;
  final String senaleticaId;
  final String tecnicoUid;
  final String tecnicoEmail;
  final DateTime fechaHora;
  final EstadoConservacion estadoConservacion;
  final String observacion;
  final String recomendacion;
  final String? fotoPath;
  /// 'dispositivo' cuando la foto vive en el teléfono (sin Firebase Storage).
  final String? fotoAlmacenamiento;

  factory Inspeccion.fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final d = doc.data() ?? <String, dynamic>{};
    return Inspeccion(
      id: doc.id,
      senaleticaId: (d['senaleticaId'] as String?) ?? '',
      tecnicoUid: (d['tecnicoUid'] as String?) ?? '',
      tecnicoEmail: (d['tecnicoEmail'] as String?) ?? '',
      fechaHora: (d['fechaHora'] as Timestamp?)?.toDate() ?? DateTime.now(),
      estadoConservacion:
          EstadoConservacion.desdeNombre(d['estadoConservacion'] as String?) ??
              EstadoConservacion.regular,
      observacion: (d['observacion'] as String?) ?? '',
      recomendacion: (d['recomendacion'] as String?) ?? '',
      fotoPath: d['fotoPath'] as String?,
      fotoAlmacenamiento: d['fotoAlmacenamiento'] as String?,
    );
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'senaleticaId': senaleticaId,
        'tecnicoUid': tecnicoUid,
        'tecnicoEmail': tecnicoEmail,
        'fechaHora': Timestamp.fromDate(fechaHora),
        'estadoConservacion': estadoConservacion.name,
        'observacion': observacion,
        'recomendacion': recomendacion,
        'fotoPath': fotoPath,
        'fotoAlmacenamiento': fotoAlmacenamiento,
      };
}
