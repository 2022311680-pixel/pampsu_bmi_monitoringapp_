// lib/models/bmi_entry.dart
class BMIEntry {
  final int? id;
  final double weightKg;
  final double heightM;
  final double bmi;
  final DateTime timestamp;

  BMIEntry({
    this.id,
    required this.weightKg,
    required this.heightM,
    required this.bmi,
    required this.timestamp,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'weightKg': weightKg,
      'heightM': heightM,
      'bmi': bmi,
      'timestamp': timestamp.toIso8601String(),
    };
  }

  factory BMIEntry.fromMap(Map<String, dynamic> map) {
    return BMIEntry(
      id: map['id'],
      weightKg: (map['weightKg'] as num).toDouble(),
      heightM: (map['heightM'] as num).toDouble(),
      bmi: (map['bmi'] as num).toDouble(),
      timestamp: DateTime.parse(map['timestamp']),
    );
  }
}
