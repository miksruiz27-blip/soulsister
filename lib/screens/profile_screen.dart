import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'personal_setup_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _darkMode = false;
  bool _notificationsEnabled = true;
  bool _autoSync = true;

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
              // User Profile Header
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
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
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 36,
                      backgroundColor: TelemetryColors.primaryContainer,
                      child: const Icon(
                        Icons.person,
                        size: 40,
                        color: TelemetryColors.onPrimaryContainer,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Alex Morgan',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: TelemetryColors.onBackground,
                            ),
                          ),
                          const SizedBox(height: 2),
                          const Text(
                            'Telemetry OS Pro • ID de Atleta #8492',
                            style: TextStyle(
                              fontSize: 13,
                              color: TelemetryColors.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              _buildStatusBadge('VO2 Máx: 56', TelemetryColors.primary),
                              const SizedBox(width: 8),
                              _buildStatusBadge('FC Reposo: 48 bpm', TelemetryColors.secondary),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Connected Hardware Bio-Sensors
              const Text(
                'Biosensores Conectados',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: TelemetryColors.onBackground,
                ),
              ),
              const SizedBox(height: 12),
              _buildSensorCard('Anillo Inteligente Gen 3', 'Conectado • 94% Batería', Icons.watch_outlined, Colors.green),
              const SizedBox(height: 8),
              _buildSensorCard('Parche Pectoral VHR', 'Sincronizando Datos • 88% Batería', Icons.monitor_heart, TelemetryColors.primary),
              const SizedBox(height: 8),
              _buildSensorCard('Reloj de Telemetría Ultra', 'Conectado • 100% Batería', Icons.watch, Colors.green),

              const SizedBox(height: 24),

              // Preferences & Settings
              const Text(
                'Preferencias y Sincronización',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: TelemetryColors.onBackground,
                ),
              ),
              const SizedBox(height: 12),

              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: const [
                    BoxShadow(
                      color: TelemetryColors.cardShadow,
                      blurRadius: 20,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Material(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  clipBehavior: Clip.antiAlias,
                  child: Column(
                    children: [
                      ListTile(
                        leading: const Icon(Icons.tune, color: TelemetryColors.primary),
                        title: const Text('Configuración Personal'),
                        subtitle: const Text('Configura entradas activas de telemetría y rendimiento esperado'),
                        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) => const PersonalSetupScreen(),
                            ),
                          );
                        },
                      ),
                      const Divider(height: 1, indent: 16, endIndent: 16),
                      SwitchListTile(
                        title: const Text('Auto-sincronización en Tiempo Real'),
                        subtitle: const Text('Transmisión continua de métricas fisiológicas'),
                        value: _autoSync,
                        activeThumbColor: TelemetryColors.primary,
                        onChanged: (val) => setState(() => _autoSync = val),
                      ),
                      const Divider(height: 1, indent: 16, endIndent: 16),
                      SwitchListTile(
                        title: const Text('Alertas de Estrés de Telemetría'),
                        subtitle: const Text('Notificar cuando el estrés del sistema supere el umbral'),
                        value: _notificationsEnabled,
                        activeThumbColor: TelemetryColors.primary,
                        onChanged: (val) => setState(() => _notificationsEnabled = val),
                      ),
                      const Divider(height: 1, indent: 16, endIndent: 16),
                      SwitchListTile(
                        title: const Text('Tema Oscuro de Interfaz'),
                        subtitle: const Text('Modo de alto contraste para baja luz'),
                        value: _darkMode,
                        activeThumbColor: TelemetryColors.primary,
                        onChanged: (val) => setState(() => _darkMode = val),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 80),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatusBadge(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.bold,
          color: color,
        ),
      ),
    );
  }

  Widget _buildSensorCard(String name, String status, IconData icon, Color statusColor) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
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
          Icon(icon, color: TelemetryColors.primary, size: 28),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: TelemetryColors.onBackground,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  status,
                  style: const TextStyle(
                    fontSize: 12,
                    color: TelemetryColors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(
              color: statusColor,
              shape: BoxShape.circle,
            ),
          ),
        ],
      ),
    );
  }
}
