import 'package:flutter/material.dart';
import '../controllers/telemetry_controller.dart';
import '../models/metric_entry.dart';
import '../services/api_service.dart';
import '../theme/app_theme.dart';
import '../widgets/silky_button.dart';

class CaptureMetricsScreen extends StatefulWidget {
  const CaptureMetricsScreen({super.key});

  @override
  State<CaptureMetricsScreen> createState() => _CaptureMetricsScreenState();
}

class _CaptureMetricsScreenState extends State<CaptureMetricsScreen> {
  double energy = 70;
  double focus = 70;
  double recovery = 70;
  double stress = 30;
  double sleepHours = 7.5;
  bool isSubmitting = false;

  Future<void> _submit() async {
    setState(() => isSubmitting = true);
    final entry = MetricEntry(
      energy: energy,
      focus: focus,
      recovery: recovery,
      sleepHours: sleepHours,
      stress: stress,
    );

    try {
      final controller = TelemetryController();
      try {
        await controller.submitMetricEntry(entry);
      } catch (_) {
        // Fallback: Post via ApiService directly if controller throws
        await ApiService().postMetricEntry(entry);
      }

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Telemetría guardada correctamente.'),
          backgroundColor: TelemetryColors.primary,
          duration: Duration(seconds: 2),
        ),
      );
      Navigator.pop(context, true); // Notify Dashboard to refresh
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No se pudo guardar. Intenta de nuevo.'),
          backgroundColor: TelemetryColors.error,
          duration: Duration(seconds: 3),
        ),
      );
    } finally {
      if (mounted) {
        setState(() => isSubmitting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: TelemetryColors.background,
      appBar: AppBar(
        backgroundColor: TelemetryColors.background,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: TelemetryColors.onSurfaceVariant),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        title: const Text(
          '¿Cómo va tu día?',
          style: TextStyle(
            fontFamily: 'Hanken Grotesk',
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: TelemetryColors.primary,
          ),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Registra la telemetría de tu día',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: TelemetryColors.onBackground,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Ingresa tus parámetros fisiológicos para actualizar tu línea base.',
                  style: TextStyle(
                    fontSize: 14,
                    color: TelemetryColors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 20),

                // 5 Metric Slider Cards
                _metricCard(
                  label: 'Sueño',
                  value: sleepHours,
                  min: 0,
                  max: 12,
                  unit: 'h',
                  onChanged: (v) => setState(() => sleepHours = v),
                  displayValue: sleepHours.toStringAsFixed(1),
                  icon: Icons.bed,
                ),
                _metricCard(
                  label: 'Energía',
                  value: energy,
                  min: 0,
                  max: 100,
                  unit: '%',
                  onChanged: (v) => setState(() => energy = v),
                  displayValue: '${energy.round()}',
                  icon: Icons.bolt,
                ),
                _metricCard(
                  label: 'Enfoque',
                  value: focus,
                  min: 0,
                  max: 100,
                  unit: '%',
                  onChanged: (v) => setState(() => focus = v),
                  displayValue: '${focus.round()}',
                  icon: Icons.center_focus_strong,
                ),
                _metricCard(
                  label: 'Recuperación',
                  value: recovery,
                  min: 0,
                  max: 100,
                  unit: '%',
                  onChanged: (v) => setState(() => recovery = v),
                  displayValue: '${recovery.round()}',
                  icon: Icons.healing,
                ),
                _metricCard(
                  label: 'Estrés',
                  value: stress,
                  min: 0,
                  max: 100,
                  unit: '%',
                  onChanged: (v) => setState(() => stress = v),
                  displayValue: '${stress.round()}',
                  icon: Icons.speed,
                ),
                const SizedBox(height: 24),

                // Pill Action Button
                SizedBox(
                  width: double.infinity,
                  height: 54,
                  child: SilkyButton(
                    onTap: isSubmitting ? null : _submit,
                    child: ElevatedButton(
                      onPressed: isSubmitting ? null : _submit,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: TelemetryColors.primaryContainer,
                        foregroundColor: Colors.white,
                        shape: const StadiumBorder(),
                        elevation: 2,
                        shadowColor: TelemetryColors.cardShadow,
                      ),
                      child: isSubmitting
                          ? const SizedBox(
                              width: 24,
                              height: 24,
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2.5,
                              ),
                            )
                          : const Text(
                              'Guardar telemetría de hoy',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                letterSpacing: 0.2,
                              ),
                            ),
                    ),
                  ),
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _metricCard({
    required String label,
    required double value,
    required double min,
    required double max,
    required String unit,
    required ValueChanged<double> onChanged,
    required String displayValue,
    required IconData icon,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: TelemetryColors.cardShadow,
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(icon, size: 18, color: TelemetryColors.primary),
                  const SizedBox(width: 8),
                  Text(
                    label,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: TelemetryColors.onBackground,
                    ),
                  ),
                ],
              ),
              Text(
                '$displayValue$unit',
                style: const TextStyle(
                  fontFamily: 'Courier', // Motorsport monospace font
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: TelemetryColors.primaryContainer,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: TelemetryColors.primaryContainer,
              inactiveTrackColor: TelemetryColors.surfaceContainerHigh,
              thumbColor: TelemetryColors.primaryContainer,
              overlayColor: TelemetryColors.primaryContainer.withValues(alpha: 0.2),
              trackHeight: 6,
            ),
            child: Slider(
              value: value.clamp(min, max),
              min: min,
              max: max,
              onChanged: onChanged,
            ),
          ),
        ],
      ),
    );
  }
}
