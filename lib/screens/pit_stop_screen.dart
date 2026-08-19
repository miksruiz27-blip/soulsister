import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class PitStopScreen extends StatefulWidget {
  const PitStopScreen({super.key});

  @override
  State<PitStopScreen> createState() => _PitStopScreenState();
}

class _PitStopScreenState extends State<PitStopScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;
  bool _isRecovering = false;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(begin: 1.0, end: 1.05).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  void _startRecoveryProtocol() {
    setState(() {
      _isRecovering = true;
    });
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: Row(
          children: const [
            Icon(Icons.battery_charging_full,
                color: TelemetryColors.primary, size: 28),
            SizedBox(width: 10),
            Text('Pit Stop Iniciado'),
          ],
        ),
        content: const Text(
          'Recalibración fisiológica de 24 minutos en progreso. Terapia acústica y sincronización ambiental activadas.',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              setState(() {
                _isRecovering = false;
              });
            },
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(),
            style: ElevatedButton.styleFrom(
              backgroundColor: TelemetryColors.primary,
              foregroundColor: Colors.white,
            ),
            child: const Text('Continuar'),
          ),
        ],
      ),
    );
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
          'Pit Stop',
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
            constraints: const BoxConstraints(maxWidth: 1024),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Page Header
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'Pit Stop',
                      style: TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                        color: TelemetryColors.primary,
                        letterSpacing: -1.0,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Inicia protocolo clínico de recuperación. Optimiza la restauración de energía y recalibración fisiológica.',
                      style: TextStyle(
                        fontSize: 14,
                        color: TelemetryColors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                // Bento Grid Layout: Recovery Canvas & Current Status
                LayoutBuilder(
                  builder: (context, constraints) {
                    final bool isWide = constraints.maxWidth > 750;
                    if (isWide) {
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Left: Recovery CTA Canvas (Spans 8/12 equivalent)
                          Expanded(
                            flex: 8,
                            child: _buildRecoveryCanvas(),
                          ),
                          const SizedBox(width: 16),
                          // Right: Current Status (Spans 4/12 equivalent)
                          Expanded(
                            flex: 4,
                            child: Column(
                              children: [
                                _buildReadinessCard(),
                                const SizedBox(height: 16),
                                _buildEstTimeCard(),
                              ],
                            ),
                          ),
                        ],
                      );
                    } else {
                      return Column(
                        children: [
                          _buildRecoveryCanvas(),
                          const SizedBox(height: 16),
                          _buildReadinessCard(),
                          const SizedBox(height: 16),
                          _buildEstTimeCard(),
                        ],
                      );
                    }
                  },
                ),
                const SizedBox(height: 32),

                // Historical Impact Section
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Expanded(
                      child: Text(
                        'Impacto del Pit Stop Anterior',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: TelemetryColors.onSurface,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    TextButton.icon(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Abriendo historial completo de recuperación...'),
                            duration: Duration(seconds: 1),
                          ),
                        );
                      },
                      icon: const Icon(Icons.arrow_forward,
                          size: 16, color: TelemetryColors.primary),
                      label: const Text(
                        'Ver Historial',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: TelemetryColors.primary,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // Historical Impact Grid (Before vs After)
                LayoutBuilder(
                  builder: (context, constraints) {
                    final bool isWide = constraints.maxWidth > 650;
                    if (isWide) {
                      return Row(
                        children: [
                          Expanded(child: _buildBeforeCard()),
                          const SizedBox(width: 16),
                          Expanded(child: _buildAfterCard()),
                        ],
                      );
                    } else {
                      return Column(
                        children: [
                          _buildBeforeCard(),
                          const SizedBox(height: 16),
                          _buildAfterCard(),
                        ],
                      );
                    }
                  },
                ),
                const SizedBox(height: 80),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Large Circular Start Recovery CTA Canvas
  Widget _buildRecoveryCanvas() {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(minHeight: 320),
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
      padding: const EdgeInsets.all(24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'SISTEMA LISTO PARA RECALIBRACIÓN',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: TelemetryColors.onSurfaceVariant,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 24),

          // Pulsing Start Recovery Button
          ScaleTransition(
            scale: _pulseAnimation,
            child: GestureDetector(
              onTap: _startRecoveryProtocol,
              child: Container(
                width: 192,
                height: 192,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _isRecovering
                      ? TelemetryColors.primaryContainer
                      : TelemetryColors.primary,
                  boxShadow: [
                    BoxShadow(
                      color: TelemetryColors.primary.withValues(alpha: 0.3),
                      blurRadius: 30,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      _isRecovering
                          ? Icons.sync
                          : Icons.battery_charging_full,
                      color: Colors.white,
                      size: 40,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _isRecovering ? 'Recuperando...' : 'Iniciar\nRecuperación',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        height: 1.1,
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
  }

  // Current Readiness Card
  Widget _buildReadinessCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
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
            children: const [
              Text(
                'Nivel de Preparación',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: TelemetryColors.onSurfaceVariant,
                  letterSpacing: 0.5,
                ),
              ),
              Icon(Icons.monitor_heart_outlined,
                  color: TelemetryColors.outline, size: 20),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: const [
              Text(
                '42',
                style: TextStyle(
                  fontFamily: 'Courier',
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  color: TelemetryColors.primary,
                ),
              ),
              SizedBox(width: 4),
              Text(
                '%',
                style: TextStyle(
                  fontSize: 16,
                  color: TelemetryColors.onSurfaceVariant,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),

          // Mini Progress Bar
          Container(
            height: 6,
            width: double.infinity,
            decoration: BoxDecoration(
              color: TelemetryColors.surfaceVariant,
              borderRadius: BorderRadius.circular(6),
            ),
            child: FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: 0.42,
              child: Container(
                decoration: BoxDecoration(
                  color: TelemetryColors.primary,
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Subóptimo. Intervención requerida.',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: TelemetryColors.error,
            ),
          ),
        ],
      ),
    );
  }

  // Estimated Recovery Time Card
  Widget _buildEstTimeCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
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
            children: const [
              Text(
                'Tiempo Est. de Recuperación',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: TelemetryColors.onSurfaceVariant,
                  letterSpacing: 0.5,
                ),
              ),
              Icon(Icons.timer_outlined,
                  color: TelemetryColors.outline, size: 20),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: const [
              Text(
                '24',
                style: TextStyle(
                  fontFamily: 'Courier',
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  color: TelemetryColors.onSurface,
                ),
              ),
              SizedBox(width: 4),
              Text(
                'min',
                style: TextStyle(
                  fontSize: 16,
                  color: TelemetryColors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Before Card: Pre-Recovery Metrics
  Widget _buildBeforeCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: const Border(
          left: BorderSide(
            color: TelemetryColors.outlineVariant,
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                'Métricas Pre-Recuperación',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: TelemetryColors.onSurfaceVariant,
                  letterSpacing: 0.5,
                ),
              ),
              Text(
                'T-Menos 30m',
                style: TextStyle(
                  fontFamily: 'Courier',
                  fontSize: 11,
                  color: TelemetryColors.onSurfaceVariant,
                ),
              ),
            ],
          ),
          const Divider(height: 20, color: TelemetryColors.surfaceVariant),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text('Energía Principal',
                  style: TextStyle(
                      fontSize: 14, color: TelemetryColors.onSurfaceVariant)),
              Text('31%',
                  style: TextStyle(
                      fontFamily: 'Courier',
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: TelemetryColors.onSurface)),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text('Vector de Enfoque',
                  style: TextStyle(
                      fontSize: 14, color: TelemetryColors.onSurfaceVariant)),
              Text('Bajo',
                  style: TextStyle(
                      fontFamily: 'Courier',
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: TelemetryColors.onSurface)),
            ],
          ),
        ],
      ),
    );
  }

  // After Card: Post-Recovery Yield
  Widget _buildAfterCard() {
    return Container(
      padding: const EdgeInsets.all(20),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                'Rendimiento Post-Recuperación',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: TelemetryColors.primary,
                  letterSpacing: 0.5,
                ),
              ),
              Text(
                '+45m después',
                style: TextStyle(
                  fontFamily: 'Courier',
                  fontSize: 11,
                  color: TelemetryColors.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const Divider(height: 20, color: TelemetryColors.surfaceVariant),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text('Energía Principal',
                  style: TextStyle(
                      fontSize: 14, color: TelemetryColors.onSurfaceVariant)),
              Row(
                children: [
                  Icon(Icons.arrow_upward,
                      size: 14, color: TelemetryColors.primary),
                  SizedBox(width: 2),
                  Text('88%',
                      style: TextStyle(
                          fontFamily: 'Courier',
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: TelemetryColors.primary)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text('Vector de Enfoque',
                  style: TextStyle(
                      fontSize: 14, color: TelemetryColors.onSurfaceVariant)),
              Row(
                children: [
                  Icon(Icons.arrow_upward,
                      size: 14, color: TelemetryColors.primary),
                  SizedBox(width: 2),
                  Text('Óptimo',
                      style: TextStyle(
                          fontFamily: 'Courier',
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: TelemetryColors.primary)),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
