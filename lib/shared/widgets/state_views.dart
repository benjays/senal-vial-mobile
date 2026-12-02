import 'package:flutter/material.dart';

class LoadingView extends StatelessWidget {
  const LoadingView({super.key, this.mensaje = 'Cargando...'});
  final String mensaje;
  @override
  Widget build(BuildContext context) => Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          const CircularProgressIndicator(),
          const SizedBox(height: 12),
          Text(mensaje),
        ]),
      );
}

class EmptyView extends StatelessWidget {
  const EmptyView({super.key, required this.mensaje, this.icono = Icons.inbox});
  final String mensaje;
  final IconData icono;
  @override
  Widget build(BuildContext context) => Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Icon(icono, size: 56, color: Colors.grey),
            const SizedBox(height: 12),
            Text(mensaje, textAlign: TextAlign.center),
          ]),
        ),
      );
}

class ErrorView extends StatelessWidget {
  const ErrorView({super.key, required this.mensaje, required this.onReintentar});
  final String mensaje;
  final VoidCallback onReintentar;
  @override
  Widget build(BuildContext context) => Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            const Icon(Icons.error_outline, size: 56, color: Colors.red),
            const SizedBox(height: 12),
            Text(mensaje, textAlign: TextAlign.center),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: onReintentar,
              icon: const Icon(Icons.refresh),
              label: const Text('Reintentar'),
            ),
          ]),
        ),
      );
}

/// Traduce excepciones de red/Firebase a mensajes comprensibles.
String mensajeDeError(Object e) {
  final t = e.toString().toLowerCase();
  if (t.contains('timeout') ||
      t.contains('unavailable') ||
      t.contains('network') ||
      t.contains('socketexception')) {
    return 'No hay conexión con el servidor. Verifica tu red e inténtalo de nuevo.';
  }
  if (t.contains('permission-denied') || t.contains('unauthorized')) {
    return 'No tienes permisos para realizar esta operación.';
  }
  if (t.contains('failed-precondition') && t.contains('index')) {
    return 'Falta un índice en Firestore (ver README, sección índices).';
  }
  return 'Ocurrió un error inesperado. Inténtalo nuevamente.';
}
