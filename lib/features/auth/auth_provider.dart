import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

import '../../data/services/auth_service.dart';

/// Estado de sesión fuera de las vistas (Provider).
class AuthProvider extends ChangeNotifier {
  AuthProvider(this._service) {
    _user = _service.usuarioActual;
    _sub = _service.cambiosSesion.listen((u) {
      _user = u;
      _inicializado = true;
      notifyListeners();
    });
  }

  final AuthService _service;
  late final StreamSubscription<User?> _sub;
  User? _user;
  bool _inicializado = false;
  bool _cargando = false;
  String? _error;

  User? get usuario => _user;
  bool get autenticado => _user != null;
  bool get inicializado => _inicializado || _user != null;
  bool get cargando => _cargando;
  String? get error => _error;

  Future<bool> iniciarSesion(String email, String password) async {
    if (_cargando) return false; // evita envíos duplicados
    _cargando = true;
    _error = null;
    notifyListeners();
    try {
      await _service.iniciarSesion(email, password);
      return true;
    } catch (e) {
      _error = AuthService.mensajeError(e);
      return false;
    } finally {
      _cargando = false;
      notifyListeners();
    }
  }

  Future<void> cerrarSesion() => _service.cerrarSesion();

  @override
  void dispose() {
    _sub.cancel();
    super.dispose();
  }
}
