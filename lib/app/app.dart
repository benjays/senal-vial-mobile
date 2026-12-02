import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/services/auth_service.dart';
import '../data/services/senaletica_repository.dart';
import '../features/auth/auth_provider.dart';
import '../features/senaletica/senaleticas_provider.dart';
import 'routes.dart';
import 'theme.dart';

class SenalVialApp extends StatelessWidget {
  const SenalVialApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider(AuthService())),
        ChangeNotifierProvider(
            create: (_) => SenaleticasProvider(SenaleticaRepository())),
      ],
      child: MaterialApp(
        title: 'Señal Vial',
        debugShowCheckedModeBanner: false,
        theme: Marca.tema(),
        initialRoute: Rutas.inicio,
        onGenerateRoute: Rutas.generar,
      ),
    );
  }
}
