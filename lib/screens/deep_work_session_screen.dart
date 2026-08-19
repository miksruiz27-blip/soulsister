import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/circular_timer_progress.dart';

class DeepWorkSessionScreen extends StatefulWidget {
  const DeepWorkSessionScreen({super.key});

  @override
  State<DeepWorkSessionScreen> createState() => _DeepWorkSessionScreenState();
}

class _DeepWorkSessionScreenState extends State<DeepWorkSessionScreen> {
  // Checklist State
  bool _phoneDnd = true;
  bool _noiseCancellation = true;
  bool _waterBottle = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: TelemetryColors.background,

      // Top Task Navigation (Generic back button intent, title "Session")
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
          'Sesión',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: TelemetryColors.primary,
          ),
        ),
      ),

      // Scrollable Content
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 1. Timer Card
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 32.0, horizontal: 20.0),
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
                  child: Column(
                    children: const [
                      CircularTimerProgress(
                        progress: 0.75,
                        elapsedTime: '45:22',
                        label: 'Trabajo Profundo Transcurrido',
                        statusText: 'Enfocando',
                        statusIcon: Icons.bolt,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // 2. Live Metrics Grid (2 Columns)
                Row(
                  children: [
                    // Focus Grip Card
                    Expanded(
                      child: _buildMetricCard(
                        title: 'Nivel de Enfoque',
                        icon: Icons.track_changes,
                        value: '94',
                        unit: '%',
                        progress: 0.94,
                        color: TelemetryColors.primary,
                      ),
                    ),
                    const SizedBox(width: 16),
                    // Mental Wear Card
                    Expanded(
                      child: _buildMetricCard(
                        title: 'Desgaste Mental',
                        icon: Icons.psychology,
                        value: '12',
                        unit: '%',
                        progress: 0.12,
                        color: TelemetryColors.secondary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                // 3. Session Checklist Section
                const Text(
                  'Lista de Verificación',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: TelemetryColors.onBackground,
                  ),
                ),
                const SizedBox(height: 12),

                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: TelemetryColors.surfaceVariant.withValues(alpha: 0.5),
                    ),
                  ),
                  child: Material(
                    color: TelemetryColors.surface,
                    borderRadius: BorderRadius.circular(16),
                    clipBehavior: Clip.antiAlias,
                    child: Column(
                      children: [
                        _buildChecktile(
                          title: 'Teléfono en Modo No Molestar',
                          value: _phoneDnd,
                          onChanged: (val) => setState(() => _phoneDnd = val ?? false),
                          showBorder: true,
                        ),
                        _buildChecktile(
                          title: 'Cancelación de ruido ACTIVADA',
                          value: _noiseCancellation,
                          onChanged: (val) =>
                              setState(() => _noiseCancellation = val ?? false),
                          showBorder: true,
                        ),
                        _buildChecktile(
                          title: 'Botella de agua llena',
                          value: _waterBottle,
                          onChanged: (val) =>
                              setState(() => _waterBottle = val ?? false),
                          showBorder: false,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 120), // Bottom clearance for sticky button
              ],
            ),
          ),
        ),
      ),

      // Bottom Sticky Action Button (Suppresses BottomNav)
      bottomSheet: Container(
        color: TelemetryColors.background,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: SafeArea(
          child: Center(
            heightFactor: 1.0,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton.icon(
                  onPressed: () {
                    _showEndSessionDialog(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFE57373), // Coral red button
                    foregroundColor: Colors.white,
                    elevation: 4,
                    shadowColor: TelemetryColors.cardShadow,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(28),
                    ),
                  ),
                  icon: const Icon(Icons.stop_circle, size: 20),
                  label: const Text(
                    'FINALIZAR SESIÓN',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.0,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMetricCard({
    required String title,
    required IconData icon,
    required String value,
    required String unit,
    required double progress,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: TelemetryColors.onSurfaceVariant,
                  letterSpacing: 0.5,
                ),
              ),
              Icon(icon, size: 18, color: color),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                value,
                style: TextStyle(
                  fontFamily: 'Courier',
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              const SizedBox(width: 4),
              Text(
                unit,
                style: const TextStyle(
                  fontFamily: 'Courier',
                  fontSize: 14,
                  color: TelemetryColors.onSurfaceVariant,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Mini Strip Indicator
          Container(
            height: 4,
            width: double.infinity,
            decoration: BoxDecoration(
              color: TelemetryColors.surfaceContainer,
              borderRadius: BorderRadius.circular(4),
            ),
            child: FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: progress,
              child: Container(
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChecktile({
    required String title,
    required bool value,
    required ValueChanged<bool?> onChanged,
    required bool showBorder,
  }) {
    return Container(
      decoration: BoxDecoration(
        border: showBorder
            ? Border(
                bottom: BorderSide(
                  color: TelemetryColors.surfaceVariant.withValues(alpha: 0.5),
                ),
              )
            : null,
      ),
      child: CheckboxListTile(
        value: value,
        onChanged: onChanged,
        activeColor: TelemetryColors.primary,
        checkColor: Colors.white,
        controlAffinity: ListTileControlAffinity.leading,
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 15,
            color: TelemetryColors.onSurface,
          ),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      ),
    );
  }

  void _showEndSessionDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('¿Finalizar Sesión de Trabajo Profundo?'),
        content: const Text(
          'Tus datos de telemetría para este período de enfoque de 45 minutos se guardarán en tus registros de sesión.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Reanudar'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop(); // Close dialog
              Navigator.of(context).maybePop(); // Leave session
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFE57373),
              foregroundColor: Colors.white,
            ),
            child: const Text('Guardar y Salir'),
          ),
        ],
      ),
    );
  }
}
