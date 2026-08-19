import 'dart:math';
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class CircularTimerProgress extends StatelessWidget {
  final double progress; // 0.0 to 1.0
  final String elapsedTime;
  final String label;
  final String statusText;
  final IconData statusIcon;

  const CircularTimerProgress({
    super.key,
    required this.progress,
    required this.elapsedTime,
    required this.label,
    required this.statusText,
    required this.statusIcon,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 256,
      height: 256,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Ambient Glow
          Container(
            width: 192,
            height: 192,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: TelemetryColors.primary.withValues(alpha: 0.06),
              boxShadow: [
                BoxShadow(
                  color: TelemetryColors.primary.withValues(alpha: 0.1),
                  blurRadius: 40,
                  spreadRadius: 20,
                ),
              ],
            ),
          ),

          // SVG-style Custom Painter Progress Ring
          CustomPaint(
            size: const Size(256, 256),
            painter: _CircularProgressPainter(progress: progress),
          ),

          // Center Text Content
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: TelemetryColors.onSurfaceVariant,
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                elapsedTime,
                style: const TextStyle(
                  fontFamily: 'Courier',
                  fontSize: 44,
                  fontWeight: FontWeight.bold,
                  color: TelemetryColors.primary,
                  letterSpacing: -1.0,
                ),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                decoration: BoxDecoration(
                  color: TelemetryColors.primaryContainer.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(statusIcon, size: 14, color: TelemetryColors.primary),
                    const SizedBox(width: 4),
                    Text(
                      statusText,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: TelemetryColors.primary,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CircularProgressPainter extends CustomPainter {
  final double progress;

  _CircularProgressPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - 16) / 2;

    // Track Paint
    final trackPaint = Paint()
      ..color = TelemetryColors.surfaceContainer
      ..strokeWidth = 8.0
      ..style = PaintingStyle.stroke;

    canvas.drawCircle(center, radius, trackPaint);

    // Active Progress Paint
    final progressPaint = Paint()
      ..color = TelemetryColors.primaryContainer
      ..strokeWidth = 8.0
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    // Rotate start angle to top (-pi / 2)
    const startAngle = -pi / 2;
    final sweepAngle = 2 * pi * progress.clamp(0.0, 1.0);

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepAngle,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _CircularProgressPainter oldDelegate) =>
      oldDelegate.progress != progress;
}
