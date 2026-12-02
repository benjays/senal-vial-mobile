import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/estado_conservacion.dart';
import '../models/senaletica.dart';

class SenaleticaNoEncontrada implements Exception {
  SenaleticaNoEncontrada(this.id);
  final String id;
}

class SenaleticaRepository {
  SenaleticaRepository([FirebaseFirestore? db])
      : _db = db ?? FirebaseFirestore.instance;
  final FirebaseFirestore _db;

  CollectionReference<Map<String, dynamic>> get _col =>
      _db.collection('senaleticas');

  static const _timeout = Duration(seconds: 15);

  Future<List<Senaletica>> listar() async {
    final snap = await _col.orderBy('id').get().timeout(_timeout);
    return snap.docs.map(Senaletica.fromDoc).toList();
  }

  Future<Senaletica> obtener(String id) async {
    final doc = await _col.doc(id).get().timeout(_timeout);
    if (!doc.exists) throw SenaleticaNoEncontrada(id);
    return Senaletica.fromDoc(doc);
  }

  /// Resuelve un código leído por QR. Acepta "SV:SIG-0001" o "SIG-0001".
  /// Lanza [SenaleticaNoEncontrada] si no existe o está inactiva (TC-06).
  Future<Senaletica> resolverQr(String contenido) async {
    final id = extraerId(contenido);
    if (id == null) throw SenaleticaNoEncontrada(contenido);
    final s = await obtener(id);
    if (!s.activa) throw SenaleticaNoEncontrada(id);
    return s;
  }

  static String? extraerId(String contenido) {
    final limpio = contenido.trim().replaceFirst(RegExp(r'^SV:'), '');
    return Senaletica.idValido(limpio) ? limpio : null;
  }

  /// Crea una señalética con ID correlativo (SIG-0001...) usando una
  /// transacción sobre contadores/senaleticas (RF-30).
  Future<Senaletica> crear({
    required String nombre,
    required String descripcion,
    required String ubicacionTexto,
    required EstadoConservacion estadoInicial,
  }) async {
    final contador = _db.collection('contadores').doc('senaleticas');
    final id = await _db.runTransaction<String>((tx) async {
      final snap = await tx.get(contador);
      final ultimo = (snap.data()?['ultimo'] as int?) ?? 0;
      final nuevo = ultimo + 1;
      final nuevoId = 'SIG-${nuevo.toString().padLeft(4, '0')}';
      final s = Senaletica(
        id: nuevoId,
        codigoQR: 'SV:$nuevoId',
        nombre: nombre,
        descripcion: descripcion,
        ubicacionTexto: ubicacionTexto,
        estadoActual: estadoInicial,
        activa: true,
        fechaInstalacion: DateTime.now(),
      );
      tx.set(contador, {'ultimo': nuevo});
      tx.set(_col.doc(nuevoId), s.toMap());
      return nuevoId;
    }).timeout(_timeout);
    return obtener(id);
  }
}
