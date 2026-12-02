import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app/routes.dart';
import '../../shared/widgets/brand_logo.dart';
import '../auth/auth_provider.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().usuario;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Señal Vial'),
        actions: [
          IconButton(
            tooltip: 'Cerrar sesión',
            icon: const Icon(Icons.logout),
            onPressed: () => context.read<AuthProvider>().cerrarSesion(),
          ),
        ],
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, c) => SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: c.maxHeight - 40),
              child: Column(children: [
                const BrandLockup(markSize: 80),
                const SizedBox(height: 8),
                Text('Técnico: ${user?.email ?? ''}'),
                const SizedBox(height: 24),
                // GridView con accesos (A.E3: layouts avanzados)
                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  children: [
                    _Acceso(
                        icono: Icons.list_alt,
                        texto: 'Señaléticas',
                        onTap: () => Navigator.pushNamed(context, Rutas.listado)),
                    _Acceso(
                        icono: Icons.qr_code_scanner,
                        texto: 'Escanear QR',
                        onTap: () => Navigator.pushNamed(context, Rutas.escaner)),
                    _Acceso(
                        icono: Icons.add_location_alt,
                        texto: 'Nueva señalética',
                        onTap: () => Navigator.pushNamed(context, Rutas.nuevaSenaletica)),
                    _Acceso(
                        icono: Icons.logout,
                        texto: 'Cerrar sesión',
                        onTap: () => context.read<AuthProvider>().cerrarSesion()),
                  ],
                ),
              ]),
            ),
          ),
        ),
      ),
    );
  }
}

class _Acceso extends StatelessWidget {
  const _Acceso({required this.icono, required this.texto, required this.onTap});
  final IconData icono;
  final String texto;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Semantics(
        button: true,
        label: texto,
        child: Material(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          elevation: 1,
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: onTap,
            child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              Icon(icono, size: 44),
              const SizedBox(height: 8),
              Text(texto,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontWeight: FontWeight.w700)),
            ]),
          ),
        ),
      );
}
