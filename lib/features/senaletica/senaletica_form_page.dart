import 'package:flutter/material.dart';

import '../../data/models/estado_conservacion.dart';
import '../../data/services/senaletica_repository.dart';
import '../../shared/validators.dart';
import '../../shared/widgets/state_views.dart';

/// RF-30: crear señalética desde terreno.
class SenaleticaFormPage extends StatefulWidget {
  const SenaleticaFormPage({super.key});
  @override
  State<SenaleticaFormPage> createState() => _SenaleticaFormPageState();
}

class _SenaleticaFormPageState extends State<SenaleticaFormPage> {
  final _form = GlobalKey<FormState>();
  final _nombre = TextEditingController();
  final _desc = TextEditingController();
  final _ubic = TextEditingController();
  final _repo = SenaleticaRepository();
  EstadoConservacion _estado = EstadoConservacion.bueno;
  bool _guardando = false;

  @override
  void dispose() {
    _nombre.dispose();
    _desc.dispose();
    _ubic.dispose();
    super.dispose();
  }

  Future<void> _guardar() async {
    if (_guardando || !_form.currentState!.validate()) return;
    setState(() => _guardando = true);
    final messenger = ScaffoldMessenger.of(context);
    try {
      final s = await _repo.crear(
        nombre: _nombre.text.trim(),
        descripcion: _desc.text.trim(),
        ubicacionTexto: _ubic.text.trim(),
        estadoInicial: _estado,
      );
      messenger.showSnackBar(SnackBar(content: Text('Señalética ${s.id} creada.')));
      if (mounted) Navigator.pop(context, s.id);
    } catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(mensajeDeError(e))));
      if (mounted) setState(() => _guardando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Nueva señalética')),
      body: Form(
        key: _form,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        child: ListView(padding: const EdgeInsets.all(16), children: [
          TextFormField(
            controller: _nombre,
            decoration: const InputDecoration(labelText: 'Nombre / tipo *'),
            validator: (v) => Validadores.requerido(v, campo: 'El nombre', max: 80),
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _desc,
            maxLines: 3,
            decoration: const InputDecoration(labelText: 'Descripción'),
            validator: Validadores.opcional,
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _ubic,
            decoration: const InputDecoration(labelText: 'Ubicación (texto) *'),
            validator: (v) => Validadores.requerido(v, campo: 'La ubicación'),
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<EstadoConservacion>(
            value: _estado,
            decoration: const InputDecoration(labelText: 'Estado de conservación *'),
            items: [
              for (final e in EstadoConservacion.values)
                DropdownMenuItem(value: e, child: Text(e.etiqueta)),
            ],
            onChanged: (v) => setState(() => _estado = v ?? _estado),
          ),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: _guardando ? null : _guardar,
            child: _guardando
                ? const SizedBox(
                    height: 22, width: 22,
                    child: CircularProgressIndicator(strokeWidth: 3))
                : const Text('GUARDAR SEÑALÉTICA'),
          ),
        ]),
      ),
    );
  }
}
