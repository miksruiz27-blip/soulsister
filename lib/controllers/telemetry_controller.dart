import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';

class TelemetryDataState {
  final double readinessScore;
  final double energyPercentage;
  final double focusPercentage;
  final double recoveryPercentage;
  final double stressLoadPercentage;
  final int heartRateBpm;
  final double spO2Percentage;
  final int activeCalories;

  const TelemetryDataState({
    required this.readinessScore,
    required this.energyPercentage,
    required this.focusPercentage,
    required this.recoveryPercentage,
    required this.stressLoadPercentage,
    required this.heartRateBpm,
    required this.spO2Percentage,
    required this.activeCalories,
  });
}

class TelemetryController extends ChangeNotifier {
  static final TelemetryController _instance = TelemetryController._internal();
  factory TelemetryController() => _instance;

  Timer? _timer;
  final Random _random = Random();
  int _listenerCount = 0;

  TelemetryDataState _state = const TelemetryDataState(
    readinessScore: 87.0,
    energyPercentage: 92.0,
    focusPercentage: 85.0,
    recoveryPercentage: 78.0,
    stressLoadPercentage: 42.0,
    heartRateBpm: 58,
    spO2Percentage: 98.0,
    activeCalories: 1840,
  );

  TelemetryDataState get state => _state;

  TelemetryController._internal();

  @override
  void addListener(VoidCallback listener) {
    super.addListener(listener);
    _listenerCount++;
    if (_listenerCount == 1) {
      _startLiveStreamSimulation();
    }
  }

  @override
  void removeListener(VoidCallback listener) {
    super.removeListener(listener);
    _listenerCount = max(0, _listenerCount - 1);
    if (_listenerCount == 0) {
      _stopLiveStreamSimulation();
    }
  }

  void _startLiveStreamSimulation() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(milliseconds: 1500), (timer) {
      if (!hasListeners) {
        _stopLiveStreamSimulation();
        return;
      }
      final double energyDelta = (_random.nextDouble() - 0.48) * 0.8;
      final double focusDelta = (_random.nextDouble() - 0.48) * 1.2;
      final double stressDelta = (_random.nextDouble() - 0.52) * 1.0;
      final int hrDelta = _random.nextInt(3) - 1;

      _state = TelemetryDataState(
        readinessScore: (_state.readinessScore + (_random.nextDouble() - 0.5) * 0.4)
            .clamp(80.0, 99.0),
        energyPercentage:
            (_state.energyPercentage + energyDelta).clamp(70.0, 99.0),
        focusPercentage:
            (_state.focusPercentage + focusDelta).clamp(65.0, 98.0),
        recoveryPercentage: _state.recoveryPercentage,
        stressLoadPercentage:
            (_state.stressLoadPercentage + stressDelta).clamp(20.0, 65.0),
        heartRateBpm: (_state.heartRateBpm + hrDelta).clamp(48, 78),
        spO2Percentage: 98.0,
        activeCalories: _state.activeCalories + (_random.nextInt(2)),
      );

      notifyListeners();
    });
  }

  void _stopLiveStreamSimulation() {
    _timer?.cancel();
    _timer = null;
  }

  @override
  void dispose() {
    _stopLiveStreamSimulation();
    super.dispose();
  }
}
