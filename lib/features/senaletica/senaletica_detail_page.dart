import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../app/routes.dart';
import '../../data/models/senaletica.dart';
import '../../data/services/senaletica_repository.dart';
import '../../shared/widgets/state_views.dart';

/// Ficha de señalética (RF-29). Recibe el ID por argumentos de ruta.
class SenaleticaDetailPage extends StatefulWidget {
  const SenaleticaDetailPage({super.key, required this.senaleticaId});
  final String senaleticaId;
  @override
  State<SenaleticaDetailPage> createState() => _SenaleticaDetailPageState();
}

class _SenaleticaDetailPageState extends State<SenaleticaDetailPage> {
  final _repo = SenaleticaRepository();
  late Future<Senaletica> _futuro;

  @override
  void initState() {
    super.initState();
    _futuro = _repo.obtener(widget.senaleticaId);
  }

  void _recargar() => setState(() => _futuro = _repo.obtener(widget.senaleticaId));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.senaleticaId)),
      body: FutureBuilder<Senaletica>(
        future: _futuro,
        builder: (context, snap) {
          if (snap.connectionState != ConnectionState.done) {
            return const LoadingView();
          }
          if (snap.hasError) {
            final e = snap.error!;
            return e is SenaleticaNoEncontrada
                ? const EmptyView(
                    mensaje: 'La señalética no existe.', icono: Icons.search_off)
                : ErrorView(mensaje: mensajeDeError(e), onReintentar: _recargar);
          }
          final s = snap.data!;
          final estado = s.estadoActual;
          return ListView(padding: const EdgeInsets.all(16), children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(s.nombre, style: Theme.of(context).textTheme.headlineSmall),
                  const SizedBox(height: 4),
                  Text('ID: ${s.id}   ·   QR: ${s.codigoQR}'),
                  const Divider(height: 24),
                  _Dato('Descripción', s.descripcion.isEmpty ? '—' : s.descripcion),
                  _Dato('Ubicación', s.ubicacionTexto.isEmpty ? '—' : s.ubicacionTexto),
                  _Dato('Instalación', s.fechaInstalacion == null
                      ? '—'
                      : DateFormat('dd-MM-yyyy').format(s.fechaInstalacion!)),
                  const SizedBox(height: 8),
                  Chip(
                    avatar: Icon(estado?.icono ?? Icons.help_outline,
                        color: estado?.color ?? Colors.grey),
                    label: Text('Estado actual: ${estado?.etiqueta ?? 'Sin evaluar'}'),
                  ),
                ]),
              ),
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              icon: const Icon(Icons.fact_check),
              label: const Text('NUEVA INSPECCIÓN'),
              onPressed: () async {
                await Navigator.pushNamed(context, Rutas.inspeccion, arguments: s.id);
                _recargar();
              },
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              icon: const Icon(Icons.history),
              label: const Text('VER INSPECCIONES ANTERIORES'),
              onPressed: () =>
                  Navigator.pushNamed(context, Rutas.historial, arguments: s.id),
            ),
          ]);
        },
      ),
    );
  }
}

class _Dato extends StatelessWidget {
  const _Dato(this.k, this.v);
  final String k, v;
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          SizedBox(width: 110, child: Text(k, style: const TextStyle(fontWeight: FontWeight.w700))),
          Expanded(child: Text(v)),
        ]),
      );
}
