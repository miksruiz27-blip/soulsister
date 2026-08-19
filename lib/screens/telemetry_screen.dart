import 'dart:math';
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/telemetry_chart.dart';

class TelemetryScreen extends StatefulWidget {
  const TelemetryScreen({super.key});

  @override
  State<TelemetryScreen> createState() => _TelemetryScreenState();
}

class _TelemetryScreenState extends State<TelemetryScreen>
    with SingleTickerProviderStateMixin {
  int _selectedSegment = 0; // 0: Baseline Analysis, 1: Live Telemetry

  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(begin: 0.4, end: 1.0).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 24.0),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1024),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Segmented Switch: Baseline Analysis vs Live Telemetry
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: TelemetryColors.surfaceContainer,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _buildSegmentButton(
                      index: 0,
                      label: 'Análisis de Base',
                      icon: Icons.analytics_outlined,
                    ),
                    _buildSegmentButton(
                      index: 1,
                      label: 'Telemetría en Vivo',
                      icon: Icons.speed_outlined,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // View 0: Baseline Analysis (Mockup HTML)
              if (_selectedSegment == 0) _buildBaselineAnalysisView(),

              // View 1: Live Telemetry Charts
              if (_selectedSegment == 1) _buildLiveTelemetryView(),

              const SizedBox(height: 80),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSegmentButton({
    required int index,
    required String label,
    required IconData icon,
  }) {
    final bool isSelected = _selectedSegment == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedSegment = index;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          boxShadow: isSelected
              ? const [
                  BoxShadow(
                    color: TelemetryColors.cardShadow,
                    blurRadius: 10,
                    offset: Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 18,
              color: isSelected
                  ? TelemetryColors.primary
                  : TelemetryColors.onSurfaceVariant,
            ),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 13,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                color: isSelected
                    ? TelemetryColors.primary
                    : TelemetryColors.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // View 0: Baseline Analysis (Matches the provided HTML mockup)
  // ---------------------------------------------------------------------------
  Widget _buildBaselineAnalysisView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header Section
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Análisis de Base',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: TelemetryColors.onBackground,
                      letterSpacing: -0.8,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Comparando las métricas de hoy con tu línea base establecida de 30 días.',
                    style: TextStyle(
                      fontSize: 14,
                      color: TelemetryColors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            OutlinedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Exportando Reporte de Línea Base de 30 días...'),
                    duration: Duration(seconds: 2),
                  ),
                );
              },
              style: OutlinedButton.styleFrom(
                foregroundColor: TelemetryColors.primary,
                side: const BorderSide(
                  color: TelemetryColors.primary,
                  width: 1.5,
                ),
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
              ),
              child: const Text(
                'Exportar Reporte',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),

        // Global Status Banner
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            border: const Border(
              left: BorderSide(
                color: TelemetryColors.primary,
                width: 4,
              ),
            ),
            boxShadow: const [
              BoxShadow(
                color: TelemetryColors.cardShadow,
                blurRadius: 20,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              // Circular Score Gauge 92
              SizedBox(
                width: 80,
                height: 80,
                child: CustomPaint(
                  painter: _ScoreGaugePainter(score: 92),
                  child: const Center(
                    child: Text(
                      '92',
                      style: TextStyle(
                        fontFamily: 'Courier',
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: TelemetryColors.primary,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 20),

              // Banner Details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 10,
                      runSpacing: 4,
                      children: [
                        const Text(
                          'Sistema Óptimo',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: TelemetryColors.onSurface,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: TelemetryColors.primaryContainer,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: const Text(
                            'NOMINAL',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: TelemetryColors.onPrimaryContainer,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Todos los parámetros biométricos primarios están dentro de los rangos funcionales esperados. Menor varianza detectada en la fase de sueño profundo.',
                      style: TextStyle(
                        fontSize: 14,
                        color: TelemetryColors.onSurfaceVariant,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),

        // Metric Cards Grid
        LayoutBuilder(
          builder: (context, constraints) {
            final bool isWide = constraints.maxWidth > 850;
            if (isWide) {
              return GridView.count(
                crossAxisCount: 3,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 1.25,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children: _buildBaselineCards(),
              );
            } else {
              return Column(
                children: _buildBaselineCards()
                    .map((card) => Padding(
                          padding: const EdgeInsets.only(bottom: 16.0),
                          child: card,
                        ))
                    .toList(),
              );
            }
          },
        ),
      ],
    );
  }

  List<Widget> _buildBaselineCards() {
    return [
      // 1. Heart Rate Card
      const BaselineMetricCard(
        title: 'FC EN REPOSO',
        icon: Icons.favorite_outline,
        value: '58',
        unit: 'bpm',
        baselineText: '60 bpm',
        badgeText: '2%',
        badgeIcon: Icons.arrow_downward,
        badgeBgColor: TelemetryColors.surfaceContainer,
        badgeTextColor: TelemetryColors.onSurface,
        valueColor: TelemetryColors.primary,
      ),

      // 2. Sleep Card
      const BaselineMetricCard(
        title: 'SUEÑO TOTAL',
        icon: Icons.bedtime_outlined,
        value: '6.2',
        unit: 'h',
        baselineText: '7.1 h',
        badgeText: '12%',
        badgeIcon: Icons.arrow_downward,
        badgeBgColor: Color(0xFFFFDAD6),
        badgeTextColor: Color(0xFF93000A),
        valueColor: TelemetryColors.onBackground,
      ),

      // 3. Focus / Cognitive Load Card
      const BaselineMetricCard(
        title: 'CARGA COGNITIVA',
        icon: Icons.psychology_outlined,
        value: '84',
        unit: 'idx',
        baselineText: '78 idx',
        badgeText: '8%',
        badgeIcon: Icons.arrow_upward,
        badgeBgColor: Color(0xFFDBFBFF),
        badgeTextColor: Color(0xFF004F55),
        valueColor: TelemetryColors.onBackground,
      ),
    ];
  }

  // ---------------------------------------------------------------------------
  // View 1: Live Telemetry Charts View
  // ---------------------------------------------------------------------------
  Widget _buildLiveTelemetryView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Telemetría en Vivo',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: TelemetryColors.onBackground,
                      letterSpacing: -0.5,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Transmisión de seguimiento fisiológico en tiempo real',
                    style: TextStyle(
                      fontSize: 14,
                      color: TelemetryColors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Row(
              children: [
                FadeTransition(
                  opacity: _pulseAnimation,
                  child: Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: TelemetryColors.error,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                const Text(
                  'EN VIVO',
                  style: TextStyle(
                    fontFamily: 'Courier',
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: TelemetryColors.error,
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 24),
        LayoutBuilder(
          builder: (context, constraints) {
            final bool isWide = constraints.maxWidth > 650;
            if (isWide) {
              return GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 1.5,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children: _buildLiveCards(),
              );
            } else {
              return Column(
                children: _buildLiveCards()
                    .map((card) => Padding(
                          padding: const EdgeInsets.only(bottom: 16.0),
                          child: card,
                        ))
                    .toList(),
              );
            }
          },
        ),
      ],
    );
  }

  List<Widget> _buildLiveCards() {
    return [
      const LiveMetricCard(
        title: 'Rendimiento de Energía',
        valueText: '72%',
        icon: Icons.bolt,
        badgeBgColor: TelemetryColors.primaryContainer,
        badgeTextColor: TelemetryColors.onPrimaryContainer,
        chartType: TelemetryChartType.energy,
      ),
      const LiveMetricCard(
        title: 'Enfoque Cognitivo',
        valueText: '88%',
        icon: Icons.psychology,
        badgeBgColor: TelemetryColors.primaryFixed,
        badgeTextColor: TelemetryColors.onPrimaryFixed,
        chartType: TelemetryChartType.focus,
      ),
      const LiveMetricCard(
        title: 'Estrés del Sistema',
        valueText: 'Bajo',
        icon: Icons.monitor_heart_outlined,
        badgeBgColor: TelemetryColors.surfaceVariant,
        badgeTextColor: TelemetryColors.onSurfaceVariant,
        chartType: TelemetryChartType.stress,
      ),
      const LiveMetricCard(
        title: 'Carga Física',
        valueText: '14.2k',
        icon: Icons.fitness_center,
        badgeBgColor: TelemetryColors.surfaceGray,
        badgeTextColor: TelemetryColors.onSurfaceVariant,
        badgeBorderColor: TelemetryColors.outlineVariant,
        chartType: TelemetryChartType.load,
      ),
    ];
  }
}

// Live Metric Card Widget
class LiveMetricCard extends StatelessWidget {
  final String title;
  final String valueText;
  final IconData icon;
  final Color badgeBgColor;
  final Color badgeTextColor;
  final Color? badgeBorderColor;
  final TelemetryChartType chartType;

  const LiveMetricCard({
    super.key,
    required this.title,
    required this.valueText,
    required this.icon,
    required this.badgeBgColor,
    required this.badgeTextColor,
    this.badgeBorderColor,
    required this.chartType,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24.0),
        boxShadow: const [
          BoxShadow(
            color: TelemetryColors.cardShadow,
            blurRadius: 20,
            offset: Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: TelemetryColors.onBackground,
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: badgeBgColor,
                  borderRadius: BorderRadius.circular(20),
                  border: badgeBorderColor != null
                      ? Border.all(color: badgeBorderColor!, width: 1)
                      : null,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(icon, size: 16, color: badgeTextColor),
                    const SizedBox(width: 4),
                    Text(
                      valueText,
                      style: TextStyle(
                        fontFamily: 'Courier',
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: badgeTextColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          TelemetryChart(type: chartType),
        ],
      ),
    );
  }
}

// Card Widget for Baseline Analysis Screen
class BaselineMetricCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final String value;
  final String unit;
  final String baselineText;
  final String badgeText;
  final IconData badgeIcon;
  final Color badgeBgColor;
  final Color badgeTextColor;
  final Color valueColor;

  const BaselineMetricCard({
    super.key,
    required this.title,
    required this.icon,
    required this.value,
    required this.unit,
    required this.baselineText,
    required this.badgeText,
    required this.badgeIcon,
    required this.badgeBgColor,
    required this.badgeTextColor,
    required this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [
          BoxShadow(
            color: TelemetryColors.cardShadow,
            blurRadius: 20,
            offset: Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Header Row: Icon + Label & Variance Badge
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Row(
                  children: [
                    Icon(icon, size: 18, color: TelemetryColors.onSurfaceVariant),
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        title,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: TelemetryColors.tertiary,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 4),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: badgeBgColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(badgeIcon, size: 13, color: badgeTextColor),
                    const SizedBox(width: 2),
                    Text(
                      badgeText,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: badgeTextColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Main Metric Value
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'HOY',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: TelemetryColors.onSurfaceVariant,
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 2),
              Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text(
                    value,
                    style: TextStyle(
                      fontFamily: 'Courier',
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      color: valueColor,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    unit,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: TelemetryColors.tertiary,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Baseline Reference Footer
          Container(
            padding: const EdgeInsets.only(top: 12),
            decoration: const BoxDecoration(
              border: Border(
                top: BorderSide(
                  color: TelemetryColors.surfaceVariant,
                  width: 1,
                ),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Línea Base',
                  style: TextStyle(
                    fontSize: 13,
                    color: TelemetryColors.onSurfaceVariant,
                  ),
                ),
                Text(
                  baselineText,
                  style: const TextStyle(
                    fontFamily: 'Courier',
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: TelemetryColors.onSurface,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Custom Painter for Score Circle Gauge (92)
class _ScoreGaugePainter extends CustomPainter {
  final double score;

  _ScoreGaugePainter({required this.score});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - 8) / 2;

    // Track
    final trackPaint = Paint()
      ..color = TelemetryColors.surfaceContainer
      ..strokeWidth = 6.0
      ..style = PaintingStyle.stroke;
    canvas.drawCircle(center, radius, trackPaint);

    // Active Arc
    final activePaint = Paint()
      ..color = TelemetryColors.primary
      ..strokeWidth = 6.0
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    const startAngle = -pi / 2;
    final sweepAngle = 2 * pi * (score / 100.0);

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepAngle,
      false,
      activePaint,
    );
  }

  @override
  bool shouldRepaint(covariant _ScoreGaugePainter oldDelegate) =>
      oldDelegate.score != score;
}
