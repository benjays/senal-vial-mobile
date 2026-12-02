import 'package:flutter_test/flutter_test.dart';
import 'package:senal_vial/data/models/estado_conservacion.dart';
import 'package:senal_vial/data/services/senaletica_repository.dart';
import 'package:senal_vial/shared/validators.dart';

void main() {
  group('Validadores', () {
    test('email válido e inválido', () {
      expect(Validadores.email('tecnico@senalvial.cl'), isNull);
      expect(Validadores.email('sin-arroba'), isNotNull);
      expect(Validadores.email(''), isNotNull);
    });
    test('password mínimo 6', () {
      expect(Validadores.password('12345'), isNotNull);
      expect(Validadores.password('123456'), isNull);
    });
    test('requerido', () {
      expect(Validadores.requerido('  '), isNotNull);
      expect(Validadores.requerido('Pare', campo: 'El nombre'), isNull);
      expect(Validadores.requerido('<script>'), isNotNull);
    });
  });

  group('QR', () {
    test('extrae ID con y sin prefijo', () {
      expect(SenaleticaRepository.extraerId('SV:SIG-0001'), 'SIG-0001');
      expect(SenaleticaRepository.extraerId(' SIG-0042 '), 'SIG-0042');
    });
    test('rechaza contenido ajeno', () {
      expect(SenaleticaRepository.extraerId('https://example.com'), isNull);
      expect(SenaleticaRepository.extraerId('SIG-1'), isNull);
    });
  });

  test('EstadoConservacion null-safe', () {
    expect(EstadoConservacion.desdeNombre('malo'), EstadoConservacion.malo);
    expect(EstadoConservacion.desdeNombre(null), isNull);
    expect(EstadoConservacion.desdeNombre('xyz'), isNull);
  });
}
