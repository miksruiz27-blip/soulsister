import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'capture_metrics_screen.dart';

class PersonalSetupScreen extends StatefulWidget {
  const PersonalSetupScreen({super.key});

  @override
  State<PersonalSetupScreen> createState() => _PersonalSetupScreenState();
}

class _PersonalSetupScreenState extends State<PersonalSetupScreen> {
  // Input telemetry toggles
  bool _sleepAnalysis = true;
  bool _exerciseLoad = true;
  bool _stimulantIntake = false;
  bool _screenTime = true;
  bool _acousticTherapy = false;

  int get _predictedScore {
    int score = 70;
    if (_sleepAnalysis) score += 10;
    if (_exerciseLoad) score += 8;
    if (_stimulantIntake) score -= 4;
    if (_screenTime) score += 4;
    if (_acousticTherapy) score += 4;
    return score.clamp(60, 99);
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
          'Configuración Personal',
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
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20.0),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header section
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'Configuración Personal',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: TelemetryColors.onBackground,
                        letterSpacing: -0.5,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Configura los datos de telemetría activos para la sesión de hoy.',
                      style: TextStyle(
                        fontSize: 14,
                        color: TelemetryColors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // Configuration List (Clinical Performance Card)
                Container(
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
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(24.0),
                    child: Column(
                      children: [
                        _buildSetupTile(
                          icon: Icons.bed,
                          title: 'Análisis de Sueño',
                          subtitle: 'Seguimiento de ciclos REM',
                          value: _sleepAnalysis,
                          onChanged: (val) => setState(() => _sleepAnalysis = val),
                          showBorder: true,
                        ),
                        _buildSetupTile(
                          icon: Icons.directions_run,
                          title: 'Carga de Ejercicio',
                          subtitle: 'Sincronización de datos cinéticos',
                          value: _exerciseLoad,
                          onChanged: (val) => setState(() => _exerciseLoad = val),
                          showBorder: true,
                        ),
                        _buildSetupTile(
                          icon: Icons.local_cafe,
                          title: 'Ingesta de Estimulantes',
                          subtitle: 'Monitoreo de cafeína',
                          value: _stimulantIntake,
                          onChanged: (val) => setState(() => _stimulantIntake = val),
                          showBorder: true,
                        ),
                        _buildSetupTile(
                          icon: Icons.smartphone,
                          title: 'Tiempo de Pantalla',
                          subtitle: 'Fatiga digital',
                          value: _screenTime,
                          onChanged: (val) => setState(() => _screenTime = val),
                          showBorder: true,
                        ),
                        _buildSetupTile(
                          icon: Icons.music_note,
                          title: 'Terapia Acústica',
                          subtitle: 'Listas de reproducción de enfoque',
                          value: _acousticTherapy,
                          onChanged: (val) => setState(() => _acousticTherapy = val),
                          showBorder: false,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 28),

                // Predicted Performance Bar
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 24.0, vertical: 20.0),
                  decoration: BoxDecoration(
                    color: TelemetryColors.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(24.0),
                    border: Border.all(
                      color: TelemetryColors.surfaceVariant.withValues(alpha: 0.5),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            'RENDIMIENTO PREDECIDO',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: TelemetryColors.onSurfaceVariant,
                              letterSpacing: 1.0,
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            'Rango Óptimo',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: TelemetryColors.onSurface,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          AnimatedSwitcher(
                            duration: const Duration(milliseconds: 250),
                            transitionBuilder: (child, animation) =>
                                FadeTransition(opacity: animation, child: child),
                            child: Text(
                              '$_predictedScore',
                              key: ValueKey<int>(_predictedScore),
                              style: const TextStyle(
                                fontFamily: 'Courier',
                                fontSize: 44,
                                fontWeight: FontWeight.bold,
                                color: TelemetryColors.primary,
                                height: 1.0,
                              ),
                            ),
                          ),
                          const SizedBox(width: 4),
                          const Text(
                            '%',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: TelemetryColors.primary,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // Button to open daily metrics capture form
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => const CaptureMetricsScreen(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: TelemetryColors.primaryContainer,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    icon: const Icon(Icons.add_chart, size: 20),
                    label: const Text(
                      'Registrar Métricas Manuales',
                      style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                const SizedBox(height: 80),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSetupTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
    required bool showBorder,
  }) {
    return Container(
      decoration: BoxDecoration(
        border: showBorder
            ? Border(
                bottom: BorderSide(
                  color: TelemetryColors.surfaceVariant.withValues(alpha: 0.5),
                  width: 1,
                ),
              )
            : null,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        child: Row(
          children: [
            // Circle Icon Container
            Container(
              width: 42,
              height: 42,
              decoration: const BoxDecoration(
                color: TelemetryColors.surfaceVariant,
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                color: TelemetryColors.primary,
                size: 22,
              ),
            ),
            const SizedBox(width: 16),

            // Title & Subtitle
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: TelemetryColors.onSurface,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 13,
                      color: TelemetryColors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),

            // Switch Toggle
            Switch(
              value: value,
              onChanged: onChanged,
              activeTrackColor: TelemetryColors.primaryContainer,
              activeThumbColor: Colors.white,
            ),
          ],
        ),
      ),
    );
  }
}
