import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/silky_button.dart';
import '../widgets/session_detail_bottom_sheet.dart';
import 'lap_times_screen.dart';

class SessionsScreen extends StatefulWidget {
  const SessionsScreen({super.key});

  @override
  State<SessionsScreen> createState() => _SessionsScreenState();
}

class _SessionsScreenState extends State<SessionsScreen> {
  String selectedFilter = 'Todas';

  final List<String> filters = ['Todas', 'Enfoque', 'Ejercicio', 'Recuperación', 'Sueño'];

  final List<Map<String, dynamic>> sessions = [
    {
      'title': 'Trabajo Profundo y Código',
      'category': 'Enfoque',
      'time': '10:00 AM - 12:30 PM',
      'duration': '2h 30m',
      'peakMetric': '89% Enfoque Prom.',
      'strain': 'Estrés Bajo',
      'icon': Icons.psychology,
      'color': TelemetryColors.primary,
    },
    {
      'title': 'Sesión de Cardio HIIT',
      'category': 'Ejercicio',
      'time': '07:15 AM - 08:00 AM',
      'duration': '45m',
      'peakMetric': '174 BPM FC Máx.',
      'strain': 'Carga Alta',
      'icon': Icons.fitness_center,
      'color': TelemetryColors.error,
    },
    {
      'title': 'Respiración y Meditación',
      'category': 'Recuperación',
      'time': 'Ayer, 09:00 PM',
      'duration': '20m',
      'peakMetric': '112ms VHR Prom.',
      'strain': 'Calma Profunda',
      'icon': Icons.self_improvement,
      'color': TelemetryColors.primaryContainer,
    },
    {
      'title': 'REM y Sueño Profundo',
      'category': 'Sueño',
      'time': 'Ayer por la noche',
      'duration': '7h 42m',
      'peakMetric': '92 Puntos',
      'strain': 'Restaurativo',
      'icon': Icons.bedtime,
      'color': TelemetryColors.secondary,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final filteredSessions = selectedFilter == 'Todas'
        ? sessions
        : sessions.where((s) => s['category'] == selectedFilter).toList();

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 24.0),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1024),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 12,
                runSpacing: 12,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Sesiones de Telemetría',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: TelemetryColors.onBackground,
                          letterSpacing: -0.5,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Registros de seguimiento fisiológico grabados',
                        style: TextStyle(
                          fontSize: 14,
                          color: TelemetryColors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                  OutlinedButton.icon(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => const LapTimesScreen(),
                        ),
                      );
                    },
                    style: OutlinedButton.styleFrom(
                      foregroundColor: TelemetryColors.primary,
                      side: const BorderSide(
                        color: TelemetryColors.primary,
                        width: 1.5,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    icon: const Icon(Icons.timer, size: 16),
                    label: const Text(
                      'Tiempos de Vuelta',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Filter Chips
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                child: Row(
                  children: filters.map((filter) {
                    final bool isSelected = selectedFilter == filter;
                    return Padding(
                      padding: const EdgeInsets.only(right: 8.0),
                      child: FilterChip(
                        label: Text(filter),
                        selected: isSelected,
                        onSelected: (bool selected) {
                          setState(() {
                            selectedFilter = filter;
                          });
                        },
                        selectedColor: TelemetryColors.primary,
                        backgroundColor: TelemetryColors.surfaceContainer,
                        labelStyle: TextStyle(
                          color: isSelected
                              ? Colors.white
                              : TelemetryColors.onSurfaceVariant,
                          fontWeight:
                              isSelected ? FontWeight.bold : FontWeight.normal,
                          fontSize: 13,
                        ),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 8),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                          side: BorderSide.none,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 24),

              // Session Logs List
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: filteredSessions.length,
                separatorBuilder: (context, index) =>
                    const SizedBox(height: 16),
                itemBuilder: (context, index) {
                  final session = filteredSessions[index];
                  return SilkyButton(
                    onTap: () {
                      SessionDetailBottomSheet.show(
                        context,
                        title: session['title'] as String,
                        date: session['time'] as String,
                        duration: session['duration'] as String,
                        peakMetric: session['peakMetric'] as String,
                        strain: session['strain'] as String,
                        isPersonalBest: index == 0,
                      );
                    },
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: const [
                          BoxShadow(
                            color: TelemetryColors.cardShadow,
                            blurRadius: 16,
                            offset: Offset(0, 4),
                          ),
                        ],
                      ),
                      padding: const EdgeInsets.all(18),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: (session['color'] as Color)
                                  .withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Icon(
                              session['icon'] as IconData,
                              color: session['color'] as Color,
                              size: 26,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  session['title'] as String,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: TelemetryColors.onBackground,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '${session['time']} • ${session['duration']}',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: TelemetryColors.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                session['peakMetric'] as String,
                                style: const TextStyle(
                                  fontFamily: 'Courier',
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold,
                                  color: TelemetryColors.primary,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 2),
                                decoration: BoxDecoration(
                                  color: TelemetryColors.surfaceContainer,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  session['strain'] as String,
                                  style: const TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w600,
                                    color: TelemetryColors.onSurfaceVariant,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 80),
            ],
          ),
        ),
      ),
    );
  }
}
