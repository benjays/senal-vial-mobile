import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../features/auth/auth_provider.dart';
import '../features/auth/login_page.dart';
import '../features/home/home_page.dart';
import '../features/inspecciones/historial_page.dart';
import '../features/inspecciones/inspeccion_form_page.dart';
import '../features/qr_scanner/qr_scanner_page.dart';
import '../features/senaletica/senaletica_detail_page.dart';
import '../features/senaletica/senaletica_form_page.dart';
import '../features/senaletica/senaleticas_page.dart';

class Rutas {
  static const inicio = '/';
  static const listado = '/senaleticas';
  static const nuevaSenaletica = '/senaleticas/nueva';
  static const detalle = '/senaleticas/detalle';
  static const escaner = '/qr';
  static const inspeccion = '/inspeccion';
  static const historial = '/historial';

  static Route<dynamic> generar(RouteSettings s) {
    final id = s.arguments is String ? s.arguments as String : '';
    final Widget page = switch (s.name) {
      listado => const SenaleticasPage(),
      nuevaSenaletica => const SenaleticaFormPage(),
      detalle => SenaleticaDetailPage(senaleticaId: id),
      escaner => const QrScannerPage(),
      inspeccion => InspeccionFormPage(senaleticaId: id),
      historial => HistorialPage(senaleticaId: id),
      _ => const HomePage(),
    };
    // Toda ruta privada pasa por el guardián de sesión (RF-28).
    return MaterialPageRoute(settings: s, builder: (_) => AuthGuard(child: page));
  }
}

/// Muestra el login si no hay sesión; si la sesión se cierra, vuelve a la raíz.
class AuthGuard extends StatelessWidget {
  const AuthGuard({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    if (!auth.inicializado) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    if (!auth.autenticado) {
      // Al cerrar sesión limpiamos la pila para que no queden pantallas privadas.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted && Navigator.of(context).canPop()) {
          Navigator.of(context).popUntil((r) => r.isFirst);
        }
      });
      return const LoginPage();
    }
    return child;
  }
}
