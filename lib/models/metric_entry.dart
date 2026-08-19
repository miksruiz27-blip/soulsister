class MetricEntry {
  final double energy;
  final double focus;
  final double recovery;
  final double sleepHours;
  final double stress;

  MetricEntry({
    required this.energy,
    required this.focus,
    required this.recovery,
    required this.sleepHours,
    required this.stress,
  });

  Map<String, dynamic> toJson() => {
        'energy': energy,
        'focus': focus,
        'recovery': recovery,
        'sleepHours': sleepHours,
        'stressRaw': stress,
      };

  factory MetricEntry.fromJson(Map<String, dynamic> json) {
    return MetricEntry(
      energy: (json['energy'] ?? 70).toDouble(),
      focus: (json['focus'] ?? 70).toDouble(),
      recovery: (json['recovery'] ?? 70).toDouble(),
      sleepHours: (json['sleepHours'] ?? 7.5).toDouble(),
      stress: (json['stressRaw'] ?? json['stress'] ?? 30).toDouble(),
    );
  }
}
