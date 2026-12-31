import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';

class PetIllustration extends StatelessWidget {
  final double size;

  const PetIllustration({super.key, this.size = 110});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _PetPainter(),
      ),
    );
  }
}

class _PetPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Soft mint circular backdrop
    final bgPaint = Paint()..color = AppColors.softMint;
    canvas.drawCircle(Offset(w * 0.5, h * 0.5), w * 0.46, bgPaint);

    // Floppy ears
    final earPaint = Paint()..color = const Color(0xFFD9A066);
    canvas.save();
    canvas.translate(w * 0.23, h * 0.44);
    canvas.rotate(0.28);
    canvas.drawOval(
      Rect.fromCenter(center: Offset.zero, width: w * 0.22, height: h * 0.36),
      earPaint,
    );
    canvas.restore();

    canvas.save();
    canvas.translate(w * 0.77, h * 0.44);
    canvas.rotate(-0.28);
    canvas.drawOval(
      Rect.fromCenter(center: Offset.zero, width: w * 0.22, height: h * 0.36),
      earPaint,
    );
    canvas.restore();

    // Head
    final headPaint = Paint()..color = const Color(0xFFF3C98B);
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(w * 0.5, h * 0.5),
        width: w * 0.54,
        height: h * 0.5,
      ),
      headPaint,
    );

    // Cream muzzle
    final muzzlePaint = Paint()..color = AppColors.cream;
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(w * 0.5, h * 0.59),
        width: w * 0.28,
        height: h * 0.2,
      ),
      muzzlePaint,
    );

    // Eyes
    final eyePaint = Paint()..color = AppColors.deepSage;
    canvas.drawCircle(Offset(w * 0.39, h * 0.45), w * 0.036, eyePaint);
    canvas.drawCircle(Offset(w * 0.61, h * 0.45), w * 0.036, eyePaint);

    // Eye highlights
    final highlightPaint = Paint()..color = AppColors.white;
    canvas.drawCircle(Offset(w * 0.40, h * 0.438), w * 0.012, highlightPaint);
    canvas.drawCircle(Offset(w * 0.62, h * 0.438), w * 0.012, highlightPaint);

    // Rosy cheeks
    final cheekPaint = Paint()..color = const Color(0xFFF4A896).withValues(alpha: 0.55);
    canvas.drawCircle(Offset(w * 0.33, h * 0.53), w * 0.045, cheekPaint);
    canvas.drawCircle(Offset(w * 0.67, h * 0.53), w * 0.045, cheekPaint);

    // Nose
    final nosePaint = Paint()..color = AppColors.deepSage;
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(w * 0.5, h * 0.55),
        width: w * 0.09,
        height: h * 0.06,
      ),
      nosePaint,
    );

    // Smile
    final smilePaint = Paint()
      ..color = AppColors.deepSage
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.022
      ..strokeCap = StrokeCap.round;
    final smilePath = Path()
      ..moveTo(w * 0.44, h * 0.61)
      ..quadraticBezierTo(w * 0.5, h * 0.66, w * 0.56, h * 0.61);
    canvas.drawPath(smilePath, smilePaint);

    // Pastel green collar
    final collarPaint = Paint()
      ..color = AppColors.sageGreen
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.055
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      Offset(w * 0.34, h * 0.75),
      Offset(w * 0.66, h * 0.75),
      collarPaint,
    );

    // Collar tag
    final tagPaint = Paint()..color = AppColors.pastelGreen;
    canvas.drawCircle(Offset(w * 0.5, h * 0.79), w * 0.045, tagPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
