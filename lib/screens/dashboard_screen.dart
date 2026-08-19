import 'package:flutter/material.dart';
import '../controllers/telemetry_controller.dart';
import '../theme/app_theme.dart';
import '../utils/silky_page_route.dart';
import '../widgets/silky_button.dart';
import 'capture_metrics_screen.dart';
import 'deep_work_session_screen.dart';
import 'race_engineer_screen.dart';
import 'pit_stop_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;
  final TelemetryController _controller = TelemetryController();

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(begin: 0.35, end: 1.0).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOutCubic),
    );

    // Fetch real performance data from GET /performance/today
    _controller.fetchPerformanceFromBackend();
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _controller,
      builder: (context, child) {
        final state = _controller.state;

        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 24.0),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1024),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 1. Hero Section Card with Glassmorphism shadow
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(28.0),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          TelemetryColors.surfaceTint.withValues(alpha: 0.12),
                          TelemetryColors.surface,
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(28.0),
                      boxShadow: const [
                        BoxShadow(
                          color: TelemetryColors.cardShadow,
                          blurRadius: 24,
                          spreadRadius: -4,
                          offset: Offset(0, 8),
                        ),
                      ],
                      border: Border.all(
                        color: TelemetryColors.surfaceVariant.withValues(alpha: 0.5),
                      ),
                    ),
                    child: Column(
                      children: [
                        // Badge: Optimal Performance
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 6),
                          decoration: BoxDecoration(
                            color: TelemetryColors.primaryContainer
                                .withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              FadeTransition(
                                opacity: _pulseAnimation,
                                child: Container(
                                  width: 8,
                                  height: 8,
                                  decoration: const BoxDecoration(
                                    color: TelemetryColors.primary,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              const Text(
                                'Rendimiento Óptimo',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: TelemetryColors.primary,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),

                        // Giant Live Score Display (87 / 100)
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.baseline,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            AnimatedSwitcher(
                              duration: const Duration(milliseconds: 300),
                              transitionBuilder: (child, animation) =>
                                  FadeTransition(opacity: animation, child: child),
                              child: Text(
                                '${state.readinessScore.round()}',
                                key: ValueKey<int>(state.readinessScore.round()),
                                style: const TextStyle(
                                  fontFamily: 'Courier',
                                  fontSize: 96,
                                  fontWeight: FontWeight.bold,
                                  color: TelemetryColors.primary,
                                  height: 1.0,
                                  letterSpacing: -3.0,
                                ),
                              ),
                            ),
                            const SizedBox(width: 6),
                            const Text(
                              '/100',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: TelemetryColors.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),

                        // Description text
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 380),
                          child: const Text(
                            'La eficiencia del sistema opera dentro de los parámetros clínicos óptimos. Se verifica la preparación para esfuerzo físico intenso.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 14,
                              color: TelemetryColors.onSurfaceVariant,
                              height: 1.4,
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),

                        // Action Buttons Row with Silky Buttons
                        Row(
                          children: [
                            Expanded(
                              flex: 3,
                              child: SilkyButton(
                                onTap: () {
                                  Navigator.of(context).push(
                                    SilkyPageRoute(
                                      page: const DeepWorkSessionScreen(),
                                    ),
                                  );
                                },
                                child: Container(
                                  padding:
                                      const EdgeInsets.symmetric(horizontal: 8, vertical: 14),
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    color: TelemetryColors.primary,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: const [
                                      Icon(Icons.play_arrow,
                                          size: 18, color: Colors.white),
                                      SizedBox(width: 4),
                                      Flexible(
                                        child: FittedBox(
                                          fit: BoxFit.scaleDown,
                                          child: Text(
                                            'Iniciar Sesión',
                                            style: TextStyle(
                                              fontSize: 13,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              flex: 2,
                              child: SilkyButton(
                                onTap: () {
                                  Navigator.of(context).push(
                                    SilkyPageRoute(
                                      page: const RaceEngineerScreen(),
                                    ),
                                  );
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 14),
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(20),
                                    border: Border.all(
                                      color: TelemetryColors.primary,
                                      width: 1.5,
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: const [
                                      Icon(Icons.psychology,
                                          size: 18, color: TelemetryColors.primary),
                                      SizedBox(width: 4),
                                      Flexible(
                                        child: FittedBox(
                                          fit: BoxFit.scaleDown,
                                          child: Text(
                                            'Ingeniero',
                                            style: TextStyle(
                                              fontSize: 13,
                                              fontWeight: FontWeight.bold,
                                              color: TelemetryColors.primary,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            SilkyButton(
                              onTap: () async {
                                final res = await Navigator.of(context).push<bool>(
                                  SilkyPageRoute(
                                    page: const CaptureMetricsScreen(),
                                  ),
                                );
                                if (res == true) {
                                  _controller.fetchPerformanceFromBackend();
                                }
                              },
                              child: Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: TelemetryColors.primaryContainer,
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: const Icon(
                                  Icons.edit_note,
                                  color: Colors.white,
                                  size: 20,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            SilkyButton(
                              onTap: () {
                                Navigator.of(context).push(
                                  SilkyPageRoute(
                                    page: const PitStopScreen(),
                                  ),
                                );
                              },
                              child: Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: TelemetryColors.surfaceContainer,
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: const Icon(
                                  Icons.battery_charging_full,
                                  color: TelemetryColors.primary,
                                  size: 20,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Quick Capture Banner
                  SilkyButton(
                    onTap: () async {
                      final res = await Navigator.of(context).push<bool>(
                        SilkyPageRoute(
                          page: const CaptureMetricsScreen(),
                        ),
                      );
                      if (res == true) {
                        _controller.fetchPerformanceFromBackend();
                      }
                    },
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: TelemetryColors.primaryContainer.withValues(alpha: 0.3),
                          width: 1.5,
                        ),
                        boxShadow: const [
                          BoxShadow(
                            color: TelemetryColors.cardShadow,
                            blurRadius: 16,
                            offset: Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: TelemetryColors.primaryContainer.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: const Icon(
                              Icons.add_chart,
                              color: TelemetryColors.primaryContainer,
                              size: 22,
                            ),
                          ),
                          const SizedBox(width: 14),
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Registrar Telemetría de Hoy',
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                    color: TelemetryColors.onBackground,
                                  ),
                                ),
                                SizedBox(height: 2),
                                Text(
                                  'Captura rápida: Sueño, Energía, Enfoque, Recuperación y Estrés',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: TelemetryColors.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Icon(
                            Icons.arrow_forward_ios,
                            size: 16,
                            color: TelemetryColors.primaryContainer,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 28),

                  // 2. Telemetría Base Section Header
                  const Text(
                    'Telemetría Base',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: TelemetryColors.onSurface,
                      letterSpacing: -0.5,
                    ),
                  ),
                  const SizedBox(height: 16),

                  // 3. Metric Cards Grid with Silky Scale Animations & Live Data
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final bool isWide = constraints.maxWidth > 650;
                      if (isWide) {
                        return GridView.count(
                          crossAxisCount: 2,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                          childAspectRatio: 1.8,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          children: _buildMetricCards(state),
                        );
                      } else {
                        return Column(
                          children: _buildMetricCards(state)
                              .map((card) => Padding(
                                    padding: const EdgeInsets.only(bottom: 16.0),
                                    child: card,
                                  ))
                              .toList(),
                        );
                      }
                    },
                  ),
                  const SizedBox(height: 80),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  List<Widget> _buildMetricCards(TelemetryDataState state) {
    return [
      // 1. Energy
      SilkyButton(
        child: BaseMetricCard(
          title: 'ENERGÍA',
          valueText: '${state.energyPercentage.round()}%',
          icon: Icons.bolt,
          iconBgColor: const Color(0xFFE6E6FA),
          iconColor: const Color(0xFF6B4E71),
          barColor: const Color(0xFF8A79AF),
          progress: state.energyPercentage / 100.0,
        ),
      ),

      // 2. Focus
      SilkyButton(
        child: BaseMetricCard(
          title: 'ENFOQUE',
          valueText: '${state.focusPercentage.round()}%',
          icon: Icons.track_changes,
          iconBgColor: const Color(0xFFE0F7FA),
          iconColor: const Color(0xFF00838F),
          barColor: const Color(0xFF26C6DA),
          progress: state.focusPercentage / 100.0,
        ),
      ),

      // 3. Recovery
      SilkyButton(
        child: BaseMetricCard(
          title: 'RECUPERACIÓN',
          valueText: '${state.recoveryPercentage.round()}%',
          icon: Icons.battery_charging_full,
          iconBgColor: const Color(0xFFFFF8E1),
          iconColor: const Color(0xFFF57F17),
          barColor: const Color(0xFFFFCA28),
          progress: state.recoveryPercentage / 100.0,
        ),
      ),

      // 4. Stress Load
      SilkyButton(
        child: BaseMetricCard(
          title: 'CARGA DE ESTRÉS',
          valueText: '${state.stressLoadPercentage.round()}%',
          icon: Icons.waves,
          iconBgColor: const Color(0xFFFCE4EC),
          iconColor: const Color(0xFFC2185B),
          barColor: const Color(0xFFF48FB1),
          progress: state.stressLoadPercentage / 100.0,
        ),
      ),
    ];
  }
}

class BaseMetricCard extends StatelessWidget {
  final String title;
  final String valueText;
  final IconData icon;
  final Color iconBgColor;
  final Color iconColor;
  final Color barColor;
  final double progress;

  const BaseMetricCard({
    super.key,
    required this.title,
    required this.valueText,
    required this.icon,
    required this.iconBgColor,
    required this.iconColor,
    required this.barColor,
    required this.progress,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: TelemetryColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: TelemetryColors.surfaceVariant.withValues(alpha: 0.5),
        ),
        boxShadow: const [
          BoxShadow(
            color: TelemetryColors.cardShadow,
            blurRadius: 16,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: iconBgColor,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: iconColor, size: 22),
              ),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                transitionBuilder: (child, animation) =>
                    FadeTransition(opacity: animation, child: child),
                child: Text(
                  valueText,
                  key: ValueKey<String>(valueText),
                  style: const TextStyle(
                    fontFamily: 'Courier',
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: TelemetryColors.onSurface,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            title,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: TelemetryColors.onSurfaceVariant,
              letterSpacing: 1.0,
            ),
          ),
          const SizedBox(height: 12),
          Container(
            height: 6,
            width: double.infinity,
            decoration: BoxDecoration(
              color: TelemetryColors.surfaceVariant,
              borderRadius: BorderRadius.circular(6),
            ),
            child: AnimatedFractionallySizedBox(
              duration: const Duration(milliseconds: 400),
              curve: Curves.easeInOutCubic,
              alignment: Alignment.centerLeft,
              widthFactor: progress.clamp(0.0, 1.0),
              child: Container(
                decoration: BoxDecoration(
                  color: barColor,
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
