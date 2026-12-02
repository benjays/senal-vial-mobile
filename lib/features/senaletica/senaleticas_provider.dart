import 'package:flutter/foundation.dart';

import '../../data/models/senaletica.dart';
import '../../data/services/senaletica_repository.dart';
import '../../shared/widgets/state_views.dart';

enum Estado { cargando, listo, vacio, error }

class SenaleticasProvider extends ChangeNotifier {
  SenaleticasProvider(this._repo);
  final SenaleticaRepository _repo;

  Estado _estado = Estado.cargando;
  List<Senaletica> _items = const [];
  String? _error;

  Estado get estado => _estado;
  List<Senaletica> get items => _items;
  String? get error => _error;

  Future<void> cargar() async {
    _estado = Estado.cargando;
    notifyListeners();
    try {
      _items = await _repo.listar();
      _estado = _items.isEmpty ? Estado.vacio : Estado.listo;
      _error = null;
    } catch (e) {
      _error = mensajeDeError(e);
      _estado = Estado.error;
    }
    notifyListeners();
  }
}
