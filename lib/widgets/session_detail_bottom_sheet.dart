import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/silky_button.dart';
import '../widgets/telemetry_chart.dart';
import '../screens/deep_work_session_screen.dart';
import '../utils/silky_page_route.dart';

class SessionDetailBottomSheet extends StatelessWidget {
  final String title;
  final String date;
  final String duration;
  final String peakMetric;
  final String strain;
  final bool isPersonalBest;

  const SessionDetailBottomSheet({
    super.key,
    required this.title,
    required this.date,
    required this.duration,
    required this.peakMetric,
    required this.strain,
    this.isPersonalBest = false,
  });

  static void show(
    BuildContext context, {
    required String title,
    required String date,
    required String duration,
    required String peakMetric,
    required String strain,
    bool isPersonalBest = false,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => SessionDetailBottomSheet(
        title: title,
        date: date,
        duration: duration,
        peakMetric: peakMetric,
        strain: strain,
        isPersonalBest: isPersonalBest,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: isDark
            ? TelemetryColors.darkSurface
            : TelemetryColors.surfaceContainerLowest,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        boxShadow: const [
          BoxShadow(
            color: TelemetryColors.cardShadow,
            blurRadius: 30,
            offset: Offset(0, -6),
          ),
        ],
      ),
      padding: EdgeInsets.only(
        left: 24,
        right: 24,
        top: 16,
        bottom: MediaQuery.of(context).padding.bottom + 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Drag Handle Indicator
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: TelemetryColors.outlineVariant,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Header: Title & Badges
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: isDark
                            ? TelemetryColors.darkOnSurface
                            : TelemetryColors.onBackground,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '$date • Duración $duration',
                      style: const TextStyle(
                        fontSize: 13,
                        color: TelemetryColors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              if (isPersonalBest)
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: TelemetryColors.primaryContainer,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text(
                    'RÉCORD',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: TelemetryColors.onPrimaryContainer,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 20),

          // Telemetry Bezier Curve Visualizer
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isDark
                  ? TelemetryColors.darkSurfaceContainer
                  : TelemetryColors.surfaceContainer,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'VECTOR DE ENFOQUE COGNITIVO',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: TelemetryColors.primary,
                    letterSpacing: 1.0,
                  ),
                ),
                SizedBox(height: 8),
                TelemetryChart(type: TelemetryChartType.focus),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Metrics Summary Grid (2x2)
          Row(
            children: [
              Expanded(
                child: _buildDetailTile(
                  context,
                  label: 'MÉTRICA MÁXIMA',
                  value: peakMetric,
                  icon: Icons.trending_up,
                  isDark: isDark,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildDetailTile(
                  context,
                  label: 'NIVEL DE ESFUERZO',
                  value: strain,
                  icon: Icons.offline_bolt,
                  isDark: isDark,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // AI Race Engineer Insight Box
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: TelemetryColors.primaryContainer.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: TelemetryColors.primaryContainer.withValues(alpha: 0.3),
              ),
            ),
            child: Row(
              children: const [
                Icon(Icons.psychology, color: TelemetryColors.primary, size: 24),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'IkkiHealth: El nivel de enfoque se mantuvo al 94% de estabilidad durante la sesión. Protocolo de recuperación recomendado en 45m.',
                    style: TextStyle(
                      fontSize: 12,
                      height: 1.3,
                      fontWeight: FontWeight.w500,
                      color: TelemetryColors.primary,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Action Button
          SilkyButton(
            onTap: () {
              Navigator.of(context).pop();
              Navigator.of(context).push(
                SilkyPageRoute(
                  page: const DeepWorkSessionScreen(),
                ),
              );
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                color: TelemetryColors.primary,
                borderRadius: BorderRadius.circular(20),
              ),
              alignment: Alignment.center,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.play_arrow, color: Colors.white, size: 20),
                  SizedBox(width: 8),
                  Text(
                    'Repetir Sprint de Enfoque',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailTile(
    BuildContext context, {
    required String label,
    required String value,
    required IconData icon,
    required bool isDark,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isDark
            ? TelemetryColors.darkSurfaceContainerHigh
            : TelemetryColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 14, color: TelemetryColors.primary),
              const SizedBox(width: 6),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: TelemetryColors.onSurfaceVariant,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: isDark
                  ? TelemetryColors.darkOnSurface
                  : TelemetryColors.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}
