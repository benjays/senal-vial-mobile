/// Validadores con expresiones regulares (A.E4: validación en tiempo real).
class Validadores {
  static final _email = RegExp(r'^[\w.+-]+@[\w-]+(\.[\w-]+)+$');
  static final _soloTexto = RegExp(r'^[\p{L}\p{N}\s.,;:()/#\-°"]+$', unicode: true);

  static String? email(String? v) {
    final t = (v ?? '').trim();
    if (t.isEmpty) return 'Ingresa tu correo.';
    if (!_email.hasMatch(t)) return 'Formato de correo inválido.';
    return null;
  }

  static String? password(String? v) {
    if ((v ?? '').isEmpty) return 'Ingresa tu contraseña.';
    if (v!.length < 6) return 'Mínimo 6 caracteres.';
    return null;
  }

  static String? requerido(String? v, {int min = 3, int max = 200, String campo = 'Este campo'}) {
    final t = (v ?? '').trim();
    if (t.isEmpty) return '$campo es obligatorio.';
    if (t.length < min) return '$campo debe tener al menos $min caracteres.';
    if (t.length > max) return '$campo admite máximo $max caracteres.';
    if (!_soloTexto.hasMatch(t)) return '$campo contiene caracteres no permitidos.';
    return null;
  }

  static String? opcional(String? v, {int max = 300}) {
    final t = (v ?? '').trim();
    if (t.isEmpty) return null;
    if (t.length > max) return 'Máximo $max caracteres.';
    if (!_soloTexto.hasMatch(t)) return 'Contiene caracteres no permitidos.';
    return null;
  }
}
