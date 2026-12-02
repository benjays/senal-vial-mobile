import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'app/app.dart';
import 'firebase_options.dart'; // generado por `flutterfire configure` (no versionado)

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  // Sin cache offline: RF-38/39/40 están excluidos y así una escritura sin
  // red no se reporta como éxito falso (TC-11).
  FirebaseFirestore.instance.settings =
      const Settings(persistenceEnabled: false);
  runApp(const SenalVialApp());
}
