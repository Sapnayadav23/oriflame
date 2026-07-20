import 'package:flutter/material.dart';

class InstagramMark extends StatelessWidget {
  final double size;
  const InstagramMark({super.key, this.size = 14});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(size: Size(size, size), painter: _InstagramPainter());
  }
}

class _InstagramPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final stroke = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.11
      ..strokeCap = StrokeCap.round;

    final rect = Rect.fromLTWH(
        size.width * 0.06, size.height * 0.06, size.width * 0.88, size.height * 0.88);
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, Radius.circular(size.width * 0.28)),
      stroke,
    );
    canvas.drawCircle(
      Offset(size.width / 2, size.height / 2),
      size.width * 0.22,
      stroke,
    );
    canvas.drawCircle(
      Offset(size.width * 0.72, size.height * 0.28),
      size.width * 0.045,
      Paint()..color = Colors.white,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class FacebookMark extends StatelessWidget {
  final double size;
  const FacebookMark({super.key, this.size = 14});

  @override
  Widget build(BuildContext context) {
    return Text(
      'f',
      style: TextStyle(
        color: Colors.white,
        fontSize: size,
        fontWeight: FontWeight.w800,
        height: 1.0,
      ),
    );
  }
}

class MessengerMark extends StatelessWidget {
  final double size;
  const MessengerMark({super.key, this.size = 14});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(size: Size(size, size), painter: _MessengerPainter());
  }
}

class _MessengerPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final fill = Paint()..color = Colors.white;

    // Rounded speech-bubble body with a small pointed tail, bottom-left.
    final w = size.width;
    final h = size.height;
    final path = Path()
      ..moveTo(w * 0.5, 0)
      ..cubicTo(w * 0.82, 0, w, h * 0.24, w, h * 0.5)
      ..cubicTo(w, h * 0.78, w * 0.8, h * 0.94, w * 0.5, h * 0.94)
      ..cubicTo(w * 0.42, h * 0.94, w * 0.34, h * 0.92, w * 0.27, h * 0.89)
      ..lineTo(w * 0.1, h)
      ..lineTo(w * 0.16, h * 0.78)
      ..cubicTo(w * 0.06, h * 0.68, 0, h * 0.56, 0, h * 0.5)
      ..cubicTo(0, h * 0.24, w * 0.18, 0, w * 0.5, 0)
      ..close();
    canvas.drawPath(path, fill);

    // Little lightning-bolt cut-out inside the bubble.
    final bolt = Paint()..color = const Color(0xFF00B2FF);
    final boltPath = Path()
      ..moveTo(w * 0.56, h * 0.22)
      ..lineTo(w * 0.30, h * 0.54)
      ..lineTo(w * 0.46, h * 0.54)
      ..lineTo(w * 0.42, h * 0.78)
      ..lineTo(w * 0.70, h * 0.44)
      ..lineTo(w * 0.53, h * 0.44)
      ..close();
    canvas.drawPath(boltPath, bolt);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Simplified TikTok "musical note" mark.
class TikTokMark extends StatelessWidget {
  final double size;
  const TikTokMark({super.key, this.size = 14});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(size: Size(size, size), painter: _TikTokPainter());
  }
}

class _TikTokPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final white = Paint()..color = Colors.white;
    final cyan = Paint()..color = const Color(0xFF25F4EE);
    final pink = Paint()..color = const Color(0xFFFE2C55);

    final noteHeadCenter = Offset(w * 0.38, h * 0.72);
    final noteHeadR = w * 0.20;

    // Colour-fringed layers (cyan/pink) peeking out, then the white note
    // on top — mirrors TikTok's signature glyph offset in miniature.
    canvas.drawCircle(noteHeadCenter.translate(-1.2, 0.6), noteHeadR, cyan);
    canvas.drawCircle(noteHeadCenter.translate(1.2, -0.6), noteHeadR, pink);
    canvas.drawCircle(noteHeadCenter, noteHeadR, white);

    final stemRect = Rect.fromLTWH(
        noteHeadCenter.dx + noteHeadR * 0.55, h * 0.08, w * 0.11, h * 0.66);
    canvas.drawRRect(
      RRect.fromRectAndRadius(stemRect, Radius.circular(w * 0.05)),
      white,
    );

    final flagPath = Path()
      ..moveTo(stemRect.right, stemRect.top)
      ..quadraticBezierTo(
          w * 0.95, h * 0.12, w * 0.92, h * 0.34)
      ..quadraticBezierTo(
          w * 0.78, h * 0.28, stemRect.right, h * 0.30)
      ..close();
    canvas.drawPath(flagPath, white);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
