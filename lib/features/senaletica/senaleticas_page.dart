import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app/routes.dart';
import '../../data/models/senaletica.dart';
import '../../shared/widgets/state_views.dart';
import 'senaleticas_provider.dart';

class SenaleticasPage extends StatefulWidget {
  const SenaleticasPage({super.key});
  @override
  State<SenaleticasPage> createState() => _SenaleticasPageState();
}

class _SenaleticasPageState extends State<SenaleticasPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
        (_) => context.read<SenaleticasProvider>().cargar());
  }

  @override
  Widget build(BuildContext context) {
    final p = context.watch<SenaleticasProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text('Señaléticas')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          await Navigator.pushNamed(context, Rutas.nuevaSenaletica);
          if (context.mounted) context.read<SenaleticasProvider>().cargar();
        },
        icon: const Icon(Icons.add),
        label: const Text('Nueva'),
      ),
      body: switch (p.estado) {
        Estado.cargando => const LoadingView(mensaje: 'Cargando señaléticas...'),
        Estado.error =>
          ErrorView(mensaje: p.error ?? 'Error', onReintentar: p.cargar),
        Estado.vacio => const EmptyView(
            mensaje: 'Aún no hay señaléticas registradas.\nCrea la primera con el botón "Nueva".',
            icono: Icons.traffic),
        Estado.listo => RefreshIndicator(
            onRefresh: p.cargar,
            child: ListView.separated(
              padding: const EdgeInsets.only(bottom: 88),
              itemCount: p.items.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (_, i) => _Fila(s: p.items[i]),
            ),
          ),
      },
    );
  }
}

class _Fila extends StatelessWidget {
  const _Fila({required this.s});
  final Senaletica s;
  @override
  Widget build(BuildContext context) {
    final estado = s.estadoActual;
    return ListTile(
      minVerticalPadding: 12,
      leading: Icon(estado?.icono ?? Icons.help_outline,
          color: estado?.color ?? Colors.grey, size: 32),
      title: Text('${s.id} · ${s.nombre}',
          style: const TextStyle(fontWeight: FontWeight.w700)),
      subtitle: Text(s.ubicacionTexto.isEmpty ? 'Sin ubicación' : s.ubicacionTexto),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => Navigator.pushNamed(context, Rutas.detalle,
          arguments: s.id), // pasa argumentos a la ficha (A.E3)
    );
  }
}
