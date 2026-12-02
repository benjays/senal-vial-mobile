import 'package:firebase_auth/firebase_auth.dart';

/// Acceso a Firebase Authentication (correo/contraseña).
class AuthService {
  AuthService([FirebaseAuth? auth]) : _auth = auth ?? FirebaseAuth.instance;
  final FirebaseAuth _auth;

  Stream<User?> get cambiosSesion => _auth.authStateChanges();
  User? get usuarioActual => _auth.currentUser;

  Future<void> iniciarSesion(String email, String password) async {
    await _auth.signInWithEmailAndPassword(
        email: email.trim(), password: password);
  }

  Future<void> cerrarSesion() => _auth.signOut();

  /// Traduce códigos de Firebase a mensajes comprensibles (sección 5 de la guía).
  static String mensajeError(Object e) {
    if (e is FirebaseAuthException) {
      switch (e.code) {
        case 'invalid-credential':
        case 'wrong-password':
        case 'user-not-found':
          return 'Credenciales inválidas. Revisa tu correo y contraseña.';
        case 'invalid-email':
          return 'El correo no tiene un formato válido.';
        case 'user-disabled':
          return 'Esta cuenta está deshabilitada.';
        case 'too-many-requests':
          return 'Demasiados intentos. Espera unos minutos e inténtalo de nuevo.';
        case 'network-request-failed':
          return 'Sin conexión. Verifica tu red e inténtalo de nuevo.';
      }
    }
    return 'No fue posible iniciar sesión. Inténtalo nuevamente.';
  }
}
