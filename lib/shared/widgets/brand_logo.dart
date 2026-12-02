import 'package:flutter/material.dart';

import '../../app/theme.dart';

/// Marca gráfica: rombo amarillo de señal con borde asfalto y visto de inspección.
class BrandMark extends StatelessWidget {
  const BrandMark({super.key, this.size = 96});
  final double size;

  @override
  Widget build(BuildContext context) => Semantics(
        label: 'Logo Señal Vial',
        child: SizedBox(
            width: size,
            height: size,
            child: CustomPaint(painter: _MarkPainter())),
      );
}

class _MarkPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size s) {
    final c = Offset(s.width / 2, s.height / 2);
    final r = s.width * 0.46;
    Path diamond(double rr) => Path()
      ..moveTo(c.dx, c.dy - rr)
      ..lineTo(c.dx + rr, c.dy)
      ..lineTo(c.dx, c.dy + rr)
      ..lineTo(c.dx - rr, c.dy)
      ..close();
    canvas.drawPath(diamond(r), Paint()..color = Marca.asfalto);
    canvas.drawPath(diamond(r * 0.88), Paint()..color = Marca.amarillo);
    final check = Path()
      ..moveTo(c.dx - r * 0.32, c.dy + r * 0.02)
      ..lineTo(c.dx - r * 0.07, c.dy + r * 0.28)
      ..lineTo(c.dx + r * 0.36, c.dy - r * 0.26);
    canvas.drawPath(
        check,
        Paint()
          ..color = Marca.asfalto
          ..style = PaintingStyle.stroke
          ..strokeWidth = s.width * 0.085
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

class BrandLockup extends StatelessWidget {
  const BrandLockup({super.key, this.dark = true, this.markSize = 72});
  final bool dark;
  final double markSize;

  @override
  Widget build(BuildContext context) {
    final fg = dark ? Marca.asfalto : Marca.blanco;
    return Column(mainAxisSize: MainAxisSize.min, children: [
      BrandMark(size: markSize),
      const SizedBox(height: 8),
      Text.rich(
        TextSpan(children: [
          TextSpan(text: 'SEÑAL ', style: TextStyle(color: fg)),
          const TextSpan(text: 'VIAL', style: TextStyle(color: Marca.naranja)),
        ]),
        style: const TextStyle(
            fontSize: 26, fontWeight: FontWeight.w900, letterSpacing: 1.5),
      ),
    ]);
  }
}
