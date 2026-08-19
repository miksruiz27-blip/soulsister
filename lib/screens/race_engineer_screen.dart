import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'deep_work_session_screen.dart';

class ChatMessage {
  final String text;
  final bool isUser;
  final String? telemetryTag;
  final bool hasTrendingUp;

  ChatMessage({
    required this.text,
    required this.isUser,
    this.telemetryTag,
    this.hasTrendingUp = false,
  });
}

class RaceEngineerScreen extends StatefulWidget {
  const RaceEngineerScreen({super.key});

  @override
  State<RaceEngineerScreen> createState() => _RaceEngineerScreenState();
}

class _RaceEngineerScreenState extends State<RaceEngineerScreen> {
  final TextEditingController _textController = TextEditingController();
  final List<ChatMessage> _messages = [
    ChatMessage(
      text:
          'Tu recuperación base es más alta de lo habitual hoy. Aprovecha para una sesión larga de enfoque en la próxima hora.',
      isUser: false,
      telemetryTag: 'ÍNDICE_RCV: 0.94',
      hasTrendingUp: true,
    ),
  ];

  void _sendMessage([String? customText]) {
    final text = customText ?? _textController.text.trim();
    if (text.isEmpty) return;

    setState(() {
      _messages.add(ChatMessage(text: text, isUser: true));
      if (customText == null) {
        _textController.clear();
      }
    });

    // Auto response simulation from AI Race Engineer
    Future.delayed(const Duration(milliseconds: 800), () {
      if (!mounted) return;
      setState(() {
        final lower = text.toLowerCase();
        if (lower.contains('meta') || lower.contains('goal')) {
          _messages.add(ChatMessage(
            text:
                'Objetivo fijado: 90 minutos de Trabajo Profundo con Nivel de Enfoque >85%. Sincronizando transmisión en tiempo real.',
            isUser: false,
            telemetryTag: 'OBJETIVO: 90 MIN',
            hasTrendingUp: true,
          ));
        } else if (lower.contains('config') || lower.contains('setup')) {
          _messages.add(ChatMessage(
            text:
                'Parámetros de telemetría ajustados: umbral de VHR en 45ms, sensibilidad de cortisol configurada para alta respuesta.',
            isUser: false,
            telemetryTag: 'CONFIG: ÓPTIMA',
            hasTrendingUp: false,
          ));
        } else {
          _messages.add(ChatMessage(
            text:
                'Transmisión de telemetría analizada. El ritmo cardíaco y la VHR indican preparación para esfuerzo cognitivo máximo.',
            isUser: false,
            telemetryTag: 'ESTADO: NOMINAL',
            hasTrendingUp: true,
          ));
        }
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
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Icon(Icons.psychology, color: TelemetryColors.primary, size: 24),
            SizedBox(width: 8),
            Flexible(
              child: Text(
                'IkkiHealth',
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontFamily: 'Hanken Grotesk',
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: TelemetryColors.primary,
                ),
              ),
            ),
          ],
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: TelemetryColors.surfaceContainer,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: TelemetryColors.primaryContainer,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 6),
                const Text(
                  'EN LÍNEA',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: TelemetryColors.onSurfaceVariant,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Chat Trajectory List
          Expanded(
            child: ListView.builder(
              physics: const BouncingScrollPhysics(),
              padding:
                  const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final message = _messages[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16.0),
                  child: message.isUser
                      ? _buildUserMessage(message)
                      : _buildAiMessage(message),
                );
              },
            ),
          ),

          // Quick Action Chips Section
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Row(
              children: [
                ElevatedButton.icon(
                  onPressed: () => _sendMessage('Fijar Meta'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: TelemetryColors.primaryContainer,
                    foregroundColor: TelemetryColors.onPrimaryContainer,
                    elevation: 1,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  ),
                  icon: const Icon(Icons.flag, size: 16),
                  label: const Text(
                    'Fijar Meta',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(width: 10),
                OutlinedButton.icon(
                  onPressed: () => _sendMessage('Ajustar Configuración'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: TelemetryColors.primaryContainer,
                    side: const BorderSide(
                      color: TelemetryColors.primaryContainer,
                      width: 1.5,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  ),
                  icon: const Icon(Icons.tune, size: 16),
                  label: const Text(
                    'Ajustar Configuración',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(width: 10),
                IconButton(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => const DeepWorkSessionScreen(),
                      ),
                    );
                  },
                  tooltip: 'Iniciar Trabajo Profundo',
                  icon: const Icon(Icons.play_circle_fill,
                      color: TelemetryColors.primary, size: 32),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // User Input Area
          SafeArea(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              decoration: const BoxDecoration(
                color: TelemetryColors.background,
              ),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: TelemetryColors.surfaceContainer,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _textController,
                        onSubmitted: (_) => _sendMessage(),
                        decoration: const InputDecoration(
                          hintText: 'Enviar consulta de telemetría...',
                          hintStyle: TextStyle(
                            color: TelemetryColors.onSurfaceVariant,
                            fontSize: 14,
                          ),
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                    IconButton(
                      icon: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: TelemetryColors.primaryContainer,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          Icons.send,
                          size: 18,
                          color: TelemetryColors.onPrimaryContainer,
                        ),
                      ),
                      onPressed: () => _sendMessage(),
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

  Widget _buildAiMessage(ChatMessage message) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        // AI Avatar
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: TelemetryColors.surfaceContainer,
            shape: BoxShape.circle,
            border: Border.all(color: TelemetryColors.outlineVariant),
            boxShadow: const [
              BoxShadow(
                color: TelemetryColors.cardShadow,
                blurRadius: 10,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: const Icon(
            Icons.psychology,
            color: TelemetryColors.primary,
            size: 20,
          ),
        ),
        const SizedBox(width: 10),

        // Message Bubble
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
                bottomRight: Radius.circular(16),
              ),
              boxShadow: const [
                BoxShadow(
                  color: TelemetryColors.cardShadow,
                  blurRadius: 16,
                  offset: Offset(0, 4),
                ),
              ],
              border: Border.all(
                color: TelemetryColors.surfaceVariant,
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Emerald Vertical Status Strip
                Container(
                  width: 4,
                  height: 48,
                  decoration: BoxDecoration(
                    color: const Color(0xFF10B981), // Emerald green
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        message.text,
                        style: const TextStyle(
                          fontSize: 15,
                          color: TelemetryColors.onSurface,
                          height: 1.4,
                        ),
                      ),
                      if (message.telemetryTag != null) ...[
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Text(
                              message.telemetryTag!,
                              style: const TextStyle(
                                fontFamily: 'Courier',
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: TelemetryColors.primary,
                              ),
                            ),
                            if (message.hasTrendingUp) ...[
                              const SizedBox(width: 4),
                              const Icon(
                                Icons.trending_up,
                                size: 16,
                                color: Color(0xFF10B981),
                              ),
                            ],
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildUserMessage(ChatMessage message) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: MediaQuery.of(context).size.width * 0.7,
          ),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: const BoxDecoration(
              color: TelemetryColors.primary,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
                bottomLeft: Radius.circular(16),
              ),
            ),
            child: Text(
              message.text,
              style: const TextStyle(
                fontSize: 15,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
