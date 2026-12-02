import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../app/routes.dart';
import '../../data/services/senaletica_repository.dart';
import '../../shared/widgets/state_views.dart';

/// RF-33 / RF-43: lee QR con la cámara real y resuelve la señalética.
class QrScannerPage extends StatefulWidget {
  const QrScannerPage({super.key});
  @override
  State<QrScannerPage> createState() => _QrScannerPageState();
}

class _QrScannerPageState extends State<QrScannerPage> {
  final _controller = MobileScannerController(
    formats: const [BarcodeFormat.qrCode],
    detectionSpeed: DetectionSpeed.noDuplicates,
  );
  final _repo = SenaleticaRepository();
  bool _procesando = false; // evita lecturas repetidas
  String? _mensaje;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _alDetectar(BarcodeCapture captura) async {
    if (_procesando) return;
    final valor = captura.barcodes
        .map((b) => b.rawValue)
        .firstWhere((v) => v != null && v.isNotEmpty, orElse: () => null);
    if (valor == null) return;

    setState(() {
      _procesando = true;
      _mensaje = null;
    });
    await _controller.stop();
    try {
      final s = await _repo.resolverQr(valor);
      if (!mounted) return;
      await Navigator.pushReplacementNamed(context, Rutas.detalle, arguments: s.id);
      return;
    } on SenaleticaNoEncontrada {
      _mensaje = 'QR desconocido: la señalética no existe o no está activa.';
    } catch (e) {
      _mensaje = mensajeDeError(e);
    }
    if (!mounted) return;
    setState(() => _procesando = false);
  }

  Future<void> _escanearDeNuevo() async {
    setState(() => _mensaje = null);
    await _controller.start();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Escanear QR')),
      body: Stack(children: [
        MobileScanner(
          controller: _controller,
          onDetect: _alDetectar,
          errorBuilder: (context, error, child) {
            final denegado =
                error.errorCode == MobileScannerErrorCode.permissionDenied;
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  const Icon(Icons.no_photography, size: 56),
                  const SizedBox(height: 12),
                  Text(
                    denegado
                        ? 'Se necesita permiso de cámara para leer el código QR. '
                            'Actívalo en los ajustes de la aplicación.'
                        : 'No se pudo iniciar la cámara.',
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  if (denegado)
                    FilledButton(
                        onPressed: openAppSettings,
                        child: const Text('ABRIR AJUSTES')),
                  const SizedBox(height: 8),
                  OutlinedButton(
                      onPressed: _escanearDeNuevo, child: const Text('REINTENTAR')),
                ]),
              ),
            );
          },
        ),
        Center(
          child: Container(
            width: 240,
            height: 240,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.amber, width: 4),
              borderRadius: BorderRadius.circular(16),
            ),
          ),
        ),
        if (_procesando && _mensaje == null)
          const Center(child: CircularProgressIndicator()),
        if (_mensaje != null)
          Positioned(
            left: 16, right: 16, bottom: 24,
            child: Card(
              color: Colors.red.shade50,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  Text(_mensaje!, textAlign: TextAlign.center),
                  const SizedBox(height: 12),
                  FilledButton(
                      onPressed: _escanearDeNuevo,
                      child: const Text('ESCANEAR DE NUEVO')),
                ]),
              ),
            ),
          ),
      ]),
    );
  }
}
