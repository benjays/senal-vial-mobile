import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../data/models/inspeccion.dart';
import '../../data/services/inspeccion_repository.dart';
import '../../shared/widgets/state_views.dart';

/// RF-45: inspecciones de la señalética, de la más reciente a la más antigua.
class HistorialPage extends StatefulWidget {
  const HistorialPage({super.key, required this.senaleticaId});
  final String senaleticaId;
  @override
  State<HistorialPage> createState() => _HistorialPageState();
}

class _HistorialPageState extends State<HistorialPage> {
  final _repo = InspeccionRepository();
  late Future<List<Inspeccion>> _futuro;

  @override
  void initState() {
    super.initState();
    _futuro = _repo.historial(widget.senaleticaId);
  }

  void _recargar() =>
      setState(() => _futuro = _repo.historial(widget.senaleticaId));

  @override
  Widget build(BuildContext context) {
    final fmt = DateFormat('dd-MM-yyyy HH:mm');
    return Scaffold(
      appBar: AppBar(title: Text('Historial ${widget.senaleticaId}')),
      body: FutureBuilder<List<Inspeccion>>(
        future: _futuro,
        builder: (context, snap) {
          if (snap.connectionState != ConnectionState.done) {
            return const LoadingView(mensaje: 'Cargando historial...');
          }
          if (snap.hasError) {
            return ErrorView(
                mensaje: mensajeDeError(snap.error!), onReintentar: _recargar);
          }
          final lista = snap.data!;
          if (lista.isEmpty) {
            return const EmptyView(
                mensaje: 'Esta señalética aún no tiene inspecciones.',
                icono: Icons.history);
          }
          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: lista.length,
            itemBuilder: (_, i) {
              final it = lista[i];
              final e = it.estadoConservacion;
              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Row(children: [
                      Icon(e.icono, color: e.color),
                      const SizedBox(width: 8),
                      Text(e.etiqueta,
                          style: TextStyle(fontWeight: FontWeight.w800, color: e.color)),
                      const Spacer(),
                      Text(fmt.format(it.fechaHora)),
                    ]),
                    const SizedBox(height: 4),
                    Text('Técnico: ${it.tecnicoEmail}',
                        style: const TextStyle(fontSize: 12)),
                    const SizedBox(height: 8),
                    Text(it.observacion),
                    if (it.recomendacion.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text('Recomendación: ${it.recomendacion}',
                          style: const TextStyle(fontStyle: FontStyle.italic)),
                    ],
                    if (it.fotoUrl != null) ...[
                      const SizedBox(height: 8),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(it.fotoUrl!,
                            height: 160,
                            width: double.infinity,
                            fit: BoxFit.cover,
                            semanticLabel: 'Fotografía de la inspección',
                            loadingBuilder: (c, w, p) => p == null
                                ? w
                                : const SizedBox(
                                    height: 160,
                                    child: Center(child: CircularProgressIndicator())),
                            errorBuilder: (c, e, s) => const SizedBox(
                                height: 60,
                                child: Center(child: Text('No se pudo cargar la foto')))),
                      ),
                    ],
                  ]),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
