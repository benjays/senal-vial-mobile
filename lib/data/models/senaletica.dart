import 'package:cloud_firestore/cloud_firestore.dart';

import 'estado_conservacion.dart';

class Senaletica {
  Senaletica({
    required this.id,
    required this.codigoQR,
    required this.nombre,
    required this.descripcion,
    required this.ubicacionTexto,
    required this.estadoActual,
    required this.activa,
    this.fechaInstalacion,
  }) {
    // Reglas de negocio esenciales (A.E4): id estable tipo SIG-0001.
    if (!idValido(id)) {
      throw ArgumentError('Identificador inválido: $id');
    }
  }

  static final RegExp _idRegExp = RegExp(r'^SIG-\d{4,}$');
  static bool idValido(String id) => _idRegExp.hasMatch(id);

  final String id;
  final String codigoQR;
  final String nombre;
  final String descripcion;
  final String ubicacionTexto;
  final EstadoConservacion? estadoActual;
  final bool activa;
  final DateTime? fechaInstalacion;

  factory Senaletica.fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final d = doc.data() ?? <String, dynamic>{};
    return Senaletica(
      id: doc.id,
      codigoQR: (d['codigoQR'] as String?) ?? doc.id,
      nombre: (d['nombre'] as String?) ?? 'Sin nombre',
      descripcion: (d['descripcion'] as String?) ?? '',
      ubicacionTexto: (d['ubicacionTexto'] as String?) ?? '',
      estadoActual: EstadoConservacion.desdeNombre(d['estadoActual'] as String?),
      activa: (d['activa'] as bool?) ?? true,
      fechaInstalacion: (d['fechaInstalacion'] as Timestamp?)?.toDate(),
    );
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'codigoQR': codigoQR,
        'nombre': nombre,
        'descripcion': descripcion,
        'ubicacionTexto': ubicacionTexto,
        'estadoActual': estadoActual?.name,
        'activa': activa,
        'fechaInstalacion':
            fechaInstalacion == null ? null : Timestamp.fromDate(fechaInstalacion!),
      };
}
