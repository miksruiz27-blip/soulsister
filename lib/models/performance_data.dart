class PerformanceData {
  final double score;
  final double? energy;
  final double? focus;
  final double? recovery;
  final double? stressLoad;

  const PerformanceData({
    required this.score,
    this.energy,
    this.focus,
    this.recovery,
    this.stressLoad,
  });

  factory PerformanceData.fromJson(Map<String, dynamic> json) {
    return PerformanceData(
      score: (json['score'] ?? json['readinessScore'] ?? json['val'] ?? 87).toDouble(),
      energy: json['energy'] != null ? (json['energy'] as num).toDouble() : null,
      focus: json['focus'] != null ? (json['focus'] as num).toDouble() : null,
      recovery: json['recovery'] != null ? (json['recovery'] as num).toDouble() : null,
      stressLoad: json['stressLoad'] != null ? (json['stressLoad'] as num).toDouble() : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'score': score,
      'energy': energy,
      'focus': focus,
      'recovery': recovery,
      'stressLoad': stressLoad,
    };
  }
}
