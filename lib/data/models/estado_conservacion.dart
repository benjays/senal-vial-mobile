import 'package:flutter/material.dart';

/// Taxonomía controlada de conservación (RF-35). No es texto libre.
enum EstadoConservacion {
  bueno('Bueno', Color(0xFF2E7D32), Icons.check_circle),
  regular('Regular', Color(0xFFEF6C00), Icons.warning_amber_rounded),
  malo('Malo', Color(0xFFC62828), Icons.cancel);

  const EstadoConservacion(this.etiqueta, this.color, this.icono);
  final String etiqueta;
  final Color color;
  final IconData icono;

  /// Convierte el valor guardado en Firestore; null/desconocido -> null (null-safe).
  static EstadoConservacion? desdeNombre(String? nombre) {
    for (final e in EstadoConservacion.values) {
      if (e.name == nombre) return e;
    }
    return null;
  }
}
