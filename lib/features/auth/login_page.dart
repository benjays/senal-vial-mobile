import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../shared/validators.dart';
import '../../shared/widgets/brand_logo.dart';
import 'auth_provider.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _form = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _pass = TextEditingController();
  bool _oculta = true;

  @override
  void dispose() {
    _email.dispose();
    _pass.dispose();
    super.dispose();
  }

  Future<void> _enviar() async {
    if (!_form.currentState!.validate()) return;
    await context.read<AuthProvider>().iniciarSesion(_email.text, _pass.text);
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Form(
                key: _form,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                child: Column(children: [
                  const BrandLockup(markSize: 96),
                  const SizedBox(height: 8),
                  const Text('Acceso para técnicos'),
                  const SizedBox(height: 28),
                  TextFormField(
                    controller: _email,
                    keyboardType: TextInputType.emailAddress,
                    autofillHints: const [AutofillHints.email],
                    decoration: const InputDecoration(
                        labelText: 'Correo', prefixIcon: Icon(Icons.email)),
                    validator: Validadores.email,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _pass,
                    obscureText: _oculta,
                    decoration: InputDecoration(
                      labelText: 'Contraseña',
                      prefixIcon: const Icon(Icons.lock),
                      suffixIcon: IconButton(
                        tooltip: _oculta ? 'Mostrar contraseña' : 'Ocultar contraseña',
                        icon: Icon(_oculta ? Icons.visibility : Icons.visibility_off),
                        onPressed: () => setState(() => _oculta = !_oculta),
                      ),
                    ),
                    validator: Validadores.password,
                    onFieldSubmitted: (_) => _enviar(),
                  ),
                  if (auth.error != null) ...[
                    const SizedBox(height: 16),
                    Semantics(
                      liveRegion: true,
                      child: Text(auth.error!,
                          style: const TextStyle(
                              color: Colors.red, fontWeight: FontWeight.w600)),
                    ),
                  ],
                  const SizedBox(height: 24),
                  FilledButton(
                    onPressed: auth.cargando ? null : _enviar,
                    child: auth.cargando
                        ? const SizedBox(
                            height: 22,
                            width: 22,
                            child: CircularProgressIndicator(strokeWidth: 3))
                        : const Text('INGRESAR'),
                  ),
                ]),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
