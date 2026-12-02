import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';

import '../../app/routes.dart';
import '../../data/models/estado_conservacion.dart';
import '../../data/services/inspeccion_repository.dart';
import '../../shared/validators.dart';
import '../../shared/widgets/state_views.dart';
import '../auth/auth_provider.dart';

/// RF-31/32/34/35/37: formulario de inspección con cámara real.
class InspeccionFormPage extends StatefulWidget {
  const InspeccionFormPage({super.key, required this.senaleticaId});
  final String senaleticaId;
  @override
  State<InspeccionFormPage> createState() => _InspeccionFormPageState();
}

class _InspeccionFormPageState extends State<InspeccionFormPage> {
  final _form = GlobalKey<FormState>();
  final _obs = TextEditingController();
  final _rec = TextEditingController();
  final _repo = InspeccionRepository();
  final _picker = ImagePicker();
  EstadoConservacion? _estado;
  File? _foto;
  bool _guardando = false;
  bool _camaraDenegada = false;

  @override
  void dispose() {
    _obs.dispose();
    _rec.dispose();
    super.dispose();
  }

  Future<void> _capturar() async {
    try {
      final x = await _picker.pickImage(
        source: ImageSource.camera, // cámara real, no galería
        imageQuality: 80,
        maxWidth: 1600,
      );
      if (x != null) {
        setState(() {
          _foto = File(x.path);
          _camaraDenegada = false;
        });
      }
    } on PlatformException catch (e) {
      if (e.code == 'camera_access_denied') {
        setState(() => _camaraDenegada = true);
      } else {
        _aviso('No se pudo abrir la cámara.');
      }
    }
  }

  void _aviso(String m) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(m)));

  Future<void> _guardar() async {
    if (_guardando) return; // bloquea pulsaciones repetidas
    if (!_form.currentState!.validate()) return;
    if (_estado == null) {
      _aviso('Selecciona el estado de conservación.');
      return;
    }
    final user = context.read<AuthProvider>().usuario;
    if (user == null) return;

    setState(() => _guardando = true);
    try {
      await _repo.guardar(
        senaleticaId: widget.senaleticaId,
        tecnicoUid: user.uid,
        tecnicoEmail: user.email ?? '',
        estado: _estado!,
        observacion: _obs.text,
        recomendacion: _rec.text,
        foto: _foto,
      );
      if (!mounted) return;
      await showDialog<void>(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('Inspección guardada'),
          content: const Text('El registro se guardó correctamente en la nube.'),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(context), child: const Text('OK'))
          ],
        ),
      );
      if (!mounted) return;
      Navigator.pushReplacementNamed(context, Rutas.historial,
          arguments: widget.senaleticaId);
    } catch (e) {
      _aviso('No se guardó la inspección. ${mensajeDeError(e)}');
      if (mounted) setState(() => _guardando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Inspección ${widget.senaleticaId}')),
      body: Form(
        key: _form,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        child: ListView(padding: const EdgeInsets.all(16), children: [
          Text('Estado de conservación *',
              style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Wrap(spacing: 8, children: [
            for (final e in EstadoConservacion.values)
              ChoiceChip(
                avatar: Icon(e.icono, color: e.color),
                label: Text(e.etiqueta),
                selected: _estado == e,
                onSelected: (_) => setState(() => _estado = e),
              ),
          ]),
          const SizedBox(height: 16),
          TextFormField(
            controller: _obs,
            maxLines: 3,
            decoration: const InputDecoration(labelText: 'Observación técnica *'),
            validator: (v) =>
                Validadores.requerido(v, campo: 'La observación', max: 500),
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _rec,
            maxLines: 2,
            decoration: const InputDecoration(labelText: 'Recomendación'),
            validator: (v) => Validadores.opcional(v, max: 500),
          ),
          const SizedBox(height: 16),
          if (_foto != null)
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.file(_foto!, height: 220, fit: BoxFit.cover),
            ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: _guardando ? null : _capturar,
            icon: const Icon(Icons.photo_camera),
            label: Text(_foto == null ? 'TOMAR FOTOGRAFÍA' : 'REPETIR FOTOGRAFÍA'),
          ),
          if (_camaraDenegada)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Column(children: [
                const Text(
                    'Permiso de cámara denegado. Actívalo en los ajustes para adjuntar fotos.',
                    style: TextStyle(color: Colors.red)),
                TextButton(
                    onPressed: openAppSettings, child: const Text('ABRIR AJUSTES')),
              ]),
            ),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: _guardando ? null : _guardar,
            child: _guardando
                ? const SizedBox(
                    height: 22, width: 22,
                    child: CircularProgressIndicator(strokeWidth: 3))
                : const Text('GUARDAR INSPECCIÓN'),
          ),
        ]),
      ),
    );
  }
}
