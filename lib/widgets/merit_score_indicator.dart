import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MeritScoreIndicator extends StatelessWidget {
  final double meritScore;

  const MeritScoreIndicator({
    super.key,
    required this.meritScore,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 185,
      height: 185,
      child: CustomPaint(
        painter: MeritCirclePainter(
          progress: (meritScore / 100).clamp(0.0, 1.0).toDouble(),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.school_outlined,
              size: 46,
              color: Color(0xFF9671C7),
            ),
            const SizedBox(height: 4),
            Text(
              meritScore.toStringAsFixed(2),
              style: GoogleFonts.poppins(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF693BA5),
              ),
            ),
            Text(
              'Merit Score',
              style: GoogleFonts.poppins(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF693BA5),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MeritCirclePainter extends CustomPainter {
  final double progress;

  MeritCirclePainter({
    required this.progress,
  });

  @override
  void paint(Canvas canvas, Size size) {
    const strokeWidth = 18.0;

    final center = Offset(
      size.width / 2,
      size.height / 2,
    );

    final radius = (math.min(size.width, size.height) - strokeWidth) / 2;

    final rect = Rect.fromCircle(
      center: center,
      radius: radius,
    );

    final backgroundPaint = Paint()
      ..color = const Color(0xFFE5DAF5)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    final progressPaint = Paint()
      ..color = const Color(0xFF914BC6)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    const startAngle = -math.pi / 2;
    const fullAngle = 2 * math.pi;
    const gap = 0.42;

    final progressAngle = fullAngle * progress;

    if (progress < 1) {
      final backgroundAngle = fullAngle - progressAngle - (gap * 2);

      if (backgroundAngle > 0) {
        canvas.drawArc(
          rect,
          startAngle + progressAngle + gap,
          backgroundAngle,
          false,
          backgroundPaint,
        );
      }
    }

    if (progress > 0) {
      canvas.drawArc(
        rect,
        startAngle,
        progressAngle,
        false,
        progressPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant MeritCirclePainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
