import 'dart:math';
import 'package:flutter/material.dart';
import 'login_screen.dart';

class BootAnimationScreen extends StatefulWidget {
  const BootAnimationScreen({super.key});

  @override
  State<BootAnimationScreen> createState() => _BootAnimationScreenState();
}

class _BootAnimationScreenState extends State<BootAnimationScreen>
    with TickerProviderStateMixin {
  late AnimationController _sequenceController;
  late AnimationController _idleController;

  // Staggered sequence animations
  late Animation<double> _glowScaleAnimation;
  late Animation<double> _glowOpacityAnimation;
  late Animation<double> _brandFadeAnimation;
  late Animation<double> _gaugeProgressAnimation;
  late Animation<double> _pulseDrawAnimation;
  late Animation<double> _numFadeAnimation;
  late Animation<double> _statusRiseAnimation;
  late Animation<double> _statusOpacityAnimation;
  late Animation<double> _idleOpacityAnimation;

  bool _hasNavigated = false;

  @override
  void initState() {
    super.initState();

    // Main sequence controller (2.4s)
    _sequenceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    );

    // Idle breathing controller (2.6s loop)
    _idleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2600),
    );

    // 1. Power-on Glow Animation
    _glowScaleAnimation = TweenSequence<double>([
      TweenSequenceItem(tween: Tween<double>(begin: 0.6, end: 1.15), weight: 60),
      TweenSequenceItem(tween: Tween<double>(begin: 1.15, end: 1.0), weight: 40),
    ]).animate(CurvedAnimation(
      parent: _sequenceController,
      curve: const Interval(0.04, 0.28, curve: Curves.easeOut),
    ));

    _glowOpacityAnimation = TweenSequence<double>([
      TweenSequenceItem(tween: Tween<double>(begin: 0.0, end: 0.18), weight: 60),
      TweenSequenceItem(tween: Tween<double>(begin: 0.18, end: 0.10), weight: 40),
    ]).animate(CurvedAnimation(
      parent: _sequenceController,
      curve: const Interval(0.04, 0.28, curve: Curves.easeOut),
    ));

    // 2. Brand mark fade-in
    _brandFadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _sequenceController,
        curve: const Interval(0.04, 0.20, curve: Curves.easeOut),
      ),
    );

    // 3. Gauge sweep (0.0 to 0.86)
    _gaugeProgressAnimation = Tween<double>(begin: 0.0, end: 0.86).animate(
      CurvedAnimation(
        parent: _sequenceController,
        curve: const Interval(0.22, 0.75, curve: Cubic(0.22, 0.9, 0.32, 1.0)),
      ),
    );

    // 4. Pulse line drawing
    _pulseDrawAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _sequenceController,
        curve: const Interval(0.18, 0.64, curve: Curves.easeOut),
      ),
    );

    // 5. Score number fade-in
    _numFadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _sequenceController,
        curve: const Interval(0.70, 0.84, curve: Curves.easeOut),
      ),
    );

    // 6. Status badge rise & fade-in
    _statusRiseAnimation = Tween<double>(begin: 8.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _sequenceController,
        curve: const Interval(0.80, 1.0, curve: Cubic(0.22, 0.9, 0.32, 1.0)),
      ),
    );

    _statusOpacityAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _sequenceController,
        curve: const Interval(0.80, 1.0, curve: Curves.easeOut),
      ),
    );

    // Idle opacity loop (1.0 to 0.45)
    _idleOpacityAnimation = TweenSequence<double>([
      TweenSequenceItem(tween: Tween<double>(begin: 1.0, end: 0.45), weight: 50),
      TweenSequenceItem(tween: Tween<double>(begin: 0.45, end: 1.0), weight: 50),
    ]).animate(CurvedAnimation(
      parent: _idleController,
      curve: Curves.easeInOut,
    ));

    // Start sequence
    _sequenceController.forward().then((_) {
      if (mounted) {
        _idleController.repeat();
        // Auto navigate to LoginScreen after a brief pause
        Future.delayed(const Duration(milliseconds: 900), () {
          _navigateToLogin();
        });
      }
    });
  }

  void _navigateToLogin() {
    if (_hasNavigated || !mounted) return;
    _hasNavigated = true;

    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 600),
        pageBuilder: (context, animation, secondaryAnimation) =>
            const LoginScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: CurvedAnimation(
              parent: animation,
              curve: Curves.easeInOut,
            ),
            child: child,
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    _sequenceController.dispose();
    _idleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const Color bgBackgroundColor = Color(0xFFEAF4F1);
    const Color brandPrimary = Color(0xFF0D5C56);
    const Color trackColor = Color(0xFFCFE3DF);
    const Color statusBgColor = Color(0xFFCFE6E1);

    return Scaffold(
      backgroundColor: bgBackgroundColor,
      body: GestureDetector(
        onTap: _navigateToLogin,
        behavior: HitTestBehavior.opaque,
        child: AnimatedBuilder(
          animation: Listenable.merge([_sequenceController, _idleController]),
          builder: (context, child) {
            final double gaugeVal = _gaugeProgressAnimation.value;
            final int displayNum = (86 * (gaugeVal / 0.86).clamp(0.0, 1.0)).round();
            final double pulseOpacity = _sequenceController.isCompleted
                ? _idleOpacityAnimation.value
                : 1.0;

            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Core Gauge & Pulse Container (220 x 220)
                  SizedBox(
                    width: 220,
                    height: 220,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        // Background Glow LED Effect
                        Transform.scale(
                          scale: _glowScaleAnimation.value,
                          child: Container(
                            width: 90,
                            height: 90,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: brandPrimary
                                  .withValues(alpha: _glowOpacityAnimation.value),
                            ),
                          ),
                        ),

                        // Circular Sweep Gauge (220 x 220)
                        CustomPaint(
                          size: const Size(220, 220),
                          painter: _CircularGaugePainter(
                            trackColor: trackColor,
                            fillColor: brandPrimary,
                            progress: gaugeVal,
                          ),
                        ),

                        // Center Contents (Brand Mark, ECG Pulse, Score Number)
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Brand Mark Circle
                            Opacity(
                              opacity: _brandFadeAnimation.value,
                              child: Container(
                                width: 40,
                                height: 40,
                                margin: const EdgeInsets.only(bottom: 10),
                                decoration: const BoxDecoration(
                                  color: brandPrimary,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.person,
                                  size: 20,
                                  color: bgBackgroundColor,
                                ),
                              ),
                            ),

                            // ECG Pulse Line Drawing (130 x 34)
                            SizedBox(
                              width: 130,
                              height: 34,
                              child: CustomPaint(
                                painter: _AnimatedEcgLinePainter(
                                  color: brandPrimary,
                                  drawProgress: _pulseDrawAnimation.value,
                                  opacity: pulseOpacity,
                                ),
                              ),
                            ),
                            const SizedBox(height: 2),

                            // Number Counter (86 / 100)
                            Opacity(
                              opacity: _numFadeAnimation.value,
                              child: Text(
                                '$displayNum / 100',
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w800,
                                  color: brandPrimary,
                                  letterSpacing: 0.3,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 34),

                  // Confirmation Badge ("Sistema listo")
                  Transform.translate(
                    offset: Offset(0, _statusRiseAnimation.value),
                    child: Opacity(
                      opacity: _statusOpacityAnimation.value,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 18, vertical: 9),
                        decoration: BoxDecoration(
                          color: statusBgColor,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 6,
                              height: 6,
                              decoration: const BoxDecoration(
                                color: brandPrimary,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Text(
                              'Sistema listo',
                              style: TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w700,
                                color: brandPrimary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

// Custom Painter for Circular Gauge
class _CircularGaugePainter extends CustomPainter {
  final Color trackColor;
  final Color fillColor;
  final double progress; // 0.0 to 0.86

  _CircularGaugePainter({
    required this.trackColor,
    required this.fillColor,
    required this.progress,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - 6) / 2; // stroke width 6

    final trackPaint = Paint()
      ..color = trackColor
      ..strokeWidth = 6.0
      ..style = PaintingStyle.stroke;

    final fillPaint = Paint()
      ..color = fillColor
      ..strokeWidth = 6.0
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    // Draw background track
    canvas.drawCircle(center, radius, trackPaint);

    // Draw filling sweep arc starting from top (-pi / 2)
    final sweepAngle = 2 * pi * progress;
    if (progress > 0) {
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        -pi / 2,
        sweepAngle,
        false,
        fillPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _CircularGaugePainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}

// Custom Painter for ECG Pulse Line Animation
class _AnimatedEcgLinePainter extends CustomPainter {
  final Color color;
  final double drawProgress; // 0.0 to 1.0
  final double opacity;

  _AnimatedEcgLinePainter({
    required this.color,
    required this.drawProgress,
    required this.opacity,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (drawProgress <= 0) return;

    final paint = Paint()
      ..color = color.withValues(alpha: opacity)
      ..strokeWidth = 2.6
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final rawPath = Path();
    final h = size.height;
    final w = size.width;

    // Path matching SVG "M0 13 H22 L29 3 L38 23 L45 13 H100" (viewBox 100x26)
    rawPath.moveTo(0, h * (13 / 26));
    rawPath.lineTo(w * (22 / 100), h * (13 / 26));
    rawPath.lineTo(w * (29 / 100), h * (3 / 26));
    rawPath.lineTo(w * (38 / 100), h * (23 / 26));
    rawPath.lineTo(w * (45 / 100), h * (13 / 26));
    rawPath.lineTo(w, h * (13 / 26));

    final metrics = rawPath.computeMetrics().toList();
    if (metrics.isEmpty) return;

    final pathMetric = metrics.first;
    final extractPath =
        pathMetric.extractPath(0, pathMetric.length * drawProgress);

    canvas.drawPath(extractPath, paint);
  }

  @override
  bool shouldRepaint(covariant _AnimatedEcgLinePainter oldDelegate) {
    return oldDelegate.drawProgress != drawProgress ||
        oldDelegate.opacity != opacity ||
        oldDelegate.color != color;
  }
}
