import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/session_detail_bottom_sheet.dart';

class LapSessionItem {
  final String month;
  final String day;
  final String title;
  final String lapTime;
  final bool isPersonalBest;
  final String? deltaText;
  final bool? isDeltaPositive;

  const LapSessionItem({
    required this.month,
    required this.day,
    required this.title,
    required this.lapTime,
    this.isPersonalBest = false,
    this.deltaText,
    this.isDeltaPositive,
  });
}

class LapTimesScreen extends StatefulWidget {
  const LapTimesScreen({super.key});

  @override
  State<LapTimesScreen> createState() => _LapTimesScreenState();
}

class _LapTimesScreenState extends State<LapTimesScreen> {
  final List<LapSessionItem> _laps = [
    const LapSessionItem(
      month: 'OCT',
      day: '12',
      title: 'Sprint de Enfoque Profundo',
      lapTime: '08:14:22',
      isPersonalBest: true,
    ),
    const LapSessionItem(
      month: 'OCT',
      day: '11',
      title: 'Operación Estándar',
      lapTime: '08:02:17',
      deltaText: '-00:12:05',
      isDeltaPositive: false,
    ),
    const LapSessionItem(
      month: 'OCT',
      day: '10',
      title: 'Fase de Recuperación',
      lapTime: '07:15:02',
      deltaText: '+00:45:10',
      isDeltaPositive: true,
    ),
    const LapSessionItem(
      month: 'OCT',
      day: '09',
      title: 'Bloque Intensivo',
      lapTime: '07:58:44',
    ),
    const LapSessionItem(
      month: 'OCT',
      day: '08',
      title: 'Calibración Base',
      lapTime: '06:45:12',
    ),
  ];

  bool _isLoadingMore = false;

  void _loadMoreLaps() {
    setState(() {
      _isLoadingMore = true;
    });
    Future.delayed(const Duration(milliseconds: 600), () {
      if (!mounted) return;
      setState(() {
        _laps.addAll([
          const LapSessionItem(
            month: 'OCT',
            day: '07',
            title: 'Sprint Cognitivo Alfa',
            lapTime: '07:30:15',
          ),
          const LapSessionItem(
            month: 'OCT',
            day: '06',
            title: 'Ciclo de Enfoque de Resistencia',
            lapTime: '08:05:40',
          ),
        ]);
        _isLoadingMore = false;
      });
    });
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
          'Tiempos de Vuelta',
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
            constraints: const BoxConstraints(maxWidth: 800),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header Section
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'Tiempos de Vuelta',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: TelemetryColors.onBackground,
                        letterSpacing: -0.5,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Rendimiento histórico de sesiones y mejores marcas.',
                      style: TextStyle(
                        fontSize: 14,
                        color: TelemetryColors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                // Laps Table Container
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: TelemetryColors.surfaceVariant),
                    boxShadow: const [
                      BoxShadow(
                        color: TelemetryColors.cardShadow,
                        blurRadius: 16,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Column(
                    children: [
                      // List Table Header
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 12),
                        color: TelemetryColors.surfaceContainer,
                        child: Row(
                          children: const [
                            SizedBox(
                              width: 64,
                              child: Text(
                                'FECHA',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                  color: TelemetryColors.onSurfaceVariant,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ),
                            Expanded(
                              child: Padding(
                                padding: EdgeInsets.symmetric(horizontal: 16),
                                child: Text(
                                  'SESIÓN',
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold,
                                    color: TelemetryColors.onSurfaceVariant,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(
                              width: 110,
                              child: Text(
                                'TIEMPO',
                                textAlign: TextAlign.right,
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                  color: TelemetryColors.onSurfaceVariant,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Lap Items List
                      ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: _laps.length,
                        separatorBuilder: (context, index) => const Divider(
                          height: 1,
                          color: TelemetryColors.surfaceVariant,
                        ),
                        itemBuilder: (context, index) {
                          final lap = _laps[index];
                          return _buildLapTile(lap);
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Load More Laps Action Button
                Center(
                  child: OutlinedButton.icon(
                    onPressed: _isLoadingMore ? null : _loadMoreLaps,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: TelemetryColors.primary,
                      side: const BorderSide(
                        color: TelemetryColors.primary,
                        width: 1.5,
                      ),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 24, vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                    ),
                    icon: _isLoadingMore
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: TelemetryColors.primary,
                            ),
                          )
                        : const Icon(Icons.expand_more, size: 20),
                    label: Text(
                      _isLoadingMore ? 'CARGANDO...' : 'CARGAR MÁS VUELTAS',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.5,
                      ),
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

  Widget _buildLapTile(LapSessionItem lap) {
    if (lap.isPersonalBest) {
      // Personal Best Highlighted Item Styling
      return InkWell(
        onTap: () {
          SessionDetailBottomSheet.show(
            context,
            title: lap.title,
            date: '${lap.month} ${lap.day}',
            duration: lap.lapTime,
            peakMetric: '94% Stability',
            strain: 'High Impact',
            isPersonalBest: lap.isPersonalBest,
          );
        },
        child: Container(
          color: TelemetryColors.primaryContainer,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Row(
            children: [
              // Date Container Box
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: const [
                    BoxShadow(
                      color: TelemetryColors.cardShadow,
                      blurRadius: 6,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      lap.month,
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: TelemetryColors.onSurfaceVariant,
                      ),
                    ),
                    Text(
                      lap.day,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: TelemetryColors.onSurface,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),

              // Title & Badge
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      lap.title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: TelemetryColors.onPrimaryContainer,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Text(
                        'MEJOR MARCA',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: TelemetryColors.primary,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Lap Time Monospace
              Text(
                lap.lapTime,
                style: const TextStyle(
                  fontFamily: 'Courier',
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: TelemetryColors.onPrimaryContainer,
                ),
              ),
            ],
          ),
        ),
      );
    } else {
      // Standard Lap Item Styling
      return InkWell(
        onTap: () {
          SessionDetailBottomSheet.show(
            context,
            title: lap.title,
            date: '${lap.month} ${lap.day}',
            duration: lap.lapTime,
            peakMetric: '88% Stability',
            strain: 'Moderate',
            isPersonalBest: false,
          );
        },
        child: Container(
          color: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Row(
            children: [
              // Date Container Box
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: TelemetryColors.surfaceContainer,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      lap.month,
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: TelemetryColors.onSurfaceVariant,
                      ),
                    ),
                    Text(
                      lap.day,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: TelemetryColors.onSurface,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),

              // Title & Delta Tag
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      lap.title,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: TelemetryColors.onSurface,
                      ),
                    ),
                    if (lap.deltaText != null) ...[
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(
                            lap.isDeltaPositive == true
                                ? Icons.arrow_upward
                                : Icons.arrow_downward,
                            size: 14,
                            color: TelemetryColors.onSurfaceVariant
                                .withValues(alpha: 0.7),
                          ),
                          const SizedBox(width: 2),
                          Text(
                            lap.deltaText!,
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: TelemetryColors.onSurfaceVariant
                                  .withValues(alpha: 0.7),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),

              // Lap Time Monospace
              Text(
                lap.lapTime,
                style: const TextStyle(
                  fontFamily: 'Courier',
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: TelemetryColors.onSurface,
                ),
              ),
            ],
          ),
        ),
      );
    }
  }
}
