import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

enum TelemetryChartType { energy, focus, stress, load }

class TelemetryChart extends StatefulWidget {
  final TelemetryChartType type;

  const TelemetryChart({
    super.key,
    required this.type,
  });

  @override
  State<TelemetryChart> createState() => _TelemetryChartState();
}

class _TelemetryChartState extends State<TelemetryChart>
    with SingleTickerProviderStateMixin {
  late AnimationController _chartController;
  late Animation<double> _chartAnimation;

  @override
  void initState() {
    super.initState();
    _chartController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _chartAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _chartController,
        curve: Curves.fastOutSlowIn,
      ),
    );
    _chartController.forward();
  }

  @override
  void dispose() {
    _chartController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 128,
      width: double.infinity,
      child: AnimatedBuilder(
        animation: _chartAnimation,
        builder: (context, child) => CustomPaint(
          painter: _TelemetryChartPainter(
            type: widget.type,
            progress: _chartAnimation.value,
          ),
        ),
      ),
    );
  }
}

class _TelemetryChartPainter extends CustomPainter {
  final TelemetryChartType type;
  final double progress;

  _TelemetryChartPainter({
    required this.type,
    required this.progress,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final double width = size.width;
    final double height = size.height;

    // 1. Draw Y-axis grid lines
    final Paint gridPaint = Paint()
      ..color = TelemetryColors.surfaceVariant.withValues(alpha: 0.5)
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;

    final double chartHeight = height - 20; // 20px reserved for X-axis labels

    for (int i = 1; i <= 3; i++) {
      final double y = chartHeight * (i / 4.0);
      canvas.drawLine(Offset(0, y), Offset(width, y), gridPaint);
    }

    // 2. Draw X-axis text labels
    _drawXLabels(canvas, width, height);

    // If progress is zero, return early
    if (progress <= 0.001) return;

    // 3. Draw Chart Path & Area Fill
    final Path fullChartPath = Path();
    Path? areaPath;
    Color strokeColor;
    Color? fillColor;
    double markerYRatio;

    // ViewBox standard reference size is 400x100 (chart height 100)
    double scaleX(double x) => (x / 400.0) * width;
    double scaleY(double y) => (y / 100.0) * chartHeight;

    switch (type) {
      case TelemetryChartType.energy:
        strokeColor = TelemetryColors.primary;
        fillColor = null;
        markerYRatio = 45.0 / 100.0;

        fullChartPath.moveTo(scaleX(0), scaleY(80));
        fullChartPath.quadraticBezierTo(
          scaleX(50), scaleY(20),
          scaleX(100), scaleY(40),
        );
        fullChartPath.cubicTo(
          scaleX(150), scaleY(50),
          scaleX(170), scaleY(60),
          scaleX(200), scaleY(60),
        );
        fullChartPath.cubicTo(
          scaleX(250), scaleY(40),
          scaleX(270), scaleY(30),
          scaleX(300), scaleY(30),
        );
        fullChartPath.quadraticBezierTo(
          scaleX(350), scaleY(40),
          scaleX(400), scaleY(50),
        );
        break;

      case TelemetryChartType.focus:
        strokeColor = TelemetryColors.primaryFixedDim;
        fillColor = null;
        markerYRatio = 25.0 / 100.0;

        fullChartPath.moveTo(scaleX(0), scaleY(50));
        fullChartPath.quadraticBezierTo(
          scaleX(100), scaleY(80),
          scaleX(150), scaleY(40),
        );
        fullChartPath.cubicTo(
          scaleX(200), scaleY(10),
          scaleX(250), scaleY(10),
          scaleX(280), scaleY(25),
        );
        fullChartPath.quadraticBezierTo(
          scaleX(340), scaleY(50),
          scaleX(400), scaleY(60),
        );
        break;

      case TelemetryChartType.stress:
        strokeColor = TelemetryColors.primaryContainer;
        fillColor = TelemetryColors.primaryContainer.withValues(alpha: 0.12);
        markerYRatio = 35.0 / 100.0;

        fullChartPath.moveTo(scaleX(0), scaleY(70));
        fullChartPath.cubicTo(
          scaleX(60), scaleY(40),
          scaleX(120), scaleY(80),
          scaleX(180), scaleY(60),
        );
        fullChartPath.cubicTo(
          scaleX(220), scaleY(45),
          scaleX(250), scaleY(25),
          scaleX(280), scaleY(35),
        );
        fullChartPath.quadraticBezierTo(
          scaleX(340), scaleY(60),
          scaleX(400), scaleY(40),
        );

        areaPath = Path.from(fullChartPath);
        areaPath.lineTo(width, chartHeight);
        areaPath.lineTo(0, chartHeight);
        areaPath.close();
        break;

      case TelemetryChartType.load:
        strokeColor = TelemetryColors.surfaceTint;
        fillColor = TelemetryColors.surfaceTint.withValues(alpha: 0.08);
        markerYRatio = 40.0 / 100.0;

        fullChartPath.moveTo(scaleX(0), scaleY(90));
        fullChartPath.quadraticBezierTo(
          scaleX(80), scaleY(70),
          scaleX(140), scaleY(40),
        );
        fullChartPath.cubicTo(
          scaleX(200), scaleY(20),
          scaleX(240), scaleY(30),
          scaleX(280), scaleY(40),
        );
        fullChartPath.quadraticBezierTo(
          scaleX(340), scaleY(50),
          scaleX(400), scaleY(30),
        );

        areaPath = Path.from(fullChartPath);
        areaPath.lineTo(width, chartHeight);
        areaPath.lineTo(0, chartHeight);
        areaPath.close();
        break;
    }

    // Clip paths according to animation progress
    final double currentWidth = width * progress;
    canvas.save();
    canvas.clipRect(Rect.fromLTWH(0, 0, currentWidth, height));

    // Draw Area Fill if defined
    if (fillColor != null && areaPath != null) {
      final Paint fillPaint = Paint()
        ..color = fillColor
        ..style = PaintingStyle.fill;
      canvas.drawPath(areaPath, fillPaint);
    }

    // Draw Stroke Line
    final Paint linePaint = Paint()
      ..color = strokeColor
      ..strokeWidth = 3.0
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawPath(fullChartPath, linePaint);

    // Draw Dashed Timeline Marker at X = 280 (scaled)
    final double markerX = scaleX(280);
    if (currentWidth >= markerX) {
      final Paint dashPaint = Paint()
        ..color = TelemetryColors.error.withValues(alpha: 0.6)
        ..strokeWidth = 1.5
        ..style = PaintingStyle.stroke;

      const double dashHeight = 4;
      const double dashSpace = 4;
      double startY = 0;

      while (startY < chartHeight) {
        canvas.drawLine(
          Offset(markerX, startY),
          Offset(markerX, (startY + dashHeight).clamp(0, chartHeight)),
          dashPaint,
        );
        startY += dashHeight + dashSpace;
      }

      // Marker Point at intersection
      final double markerY = scaleY(markerYRatio * 100);
      final Paint markerPointPaint = Paint()
        ..color = TelemetryColors.error
        ..style = PaintingStyle.fill;
      canvas.drawCircle(Offset(markerX, markerY), 4.5, markerPointPaint);

      final Paint markerOuterPaint = Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0;
      canvas.drawCircle(Offset(markerX, markerY), 4.5, markerOuterPaint);
    }

    canvas.restore();
  }

  void _drawXLabels(Canvas canvas, double width, double height) {
    final double y = height - 16;
    final List<String> labels = ['06:00', '12:00', '18:00'];
    final List<double> xPosRatios = [0.1, 0.5, 0.85];

    for (int i = 0; i < labels.length; i++) {
      final TextSpan span = TextSpan(
        text: labels[i],
        style: const TextStyle(
          fontFamily: 'Courier',
          fontSize: 10,
          color: TelemetryColors.outline,
          fontWeight: FontWeight.w500,
        ),
      );
      final TextPainter tp = TextPainter(
        text: span,
        textDirection: TextDirection.ltr,
      );
      tp.layout();
      tp.paint(canvas, Offset(width * xPosRatios[i] - (tp.width / 2), y));
    }
  }

  @override
  bool shouldRepaint(covariant _TelemetryChartPainter oldDelegate) {
    return oldDelegate.progress != progress || oldDelegate.type != type;
  }
}
