import 'package:flutter/material.dart';
import 'controllers/theme_controller.dart';
import 'theme/app_theme.dart';
import 'screens/boot_animation_screen.dart';

void main() {
  runApp(const TelemetryApp());
}

class TelemetryApp extends StatelessWidget {
  const TelemetryApp({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeController themeController = ThemeController();

    return ListenableBuilder(
      listenable: themeController,
      builder: (context, child) {
        return MaterialApp(
          title: 'Telemetry OS',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: themeController.themeMode,
          home: const BootAnimationScreen(),
        );
      },
    );
  }
}
