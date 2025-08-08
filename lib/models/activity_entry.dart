enum ActivityType {
  walking,
  running,
  cycling,
  swimming,
  gym,
  yoga,
  other,
}

class ActivityEntry {
  final String id;
  final ActivityType type;
  final int duration; // dakika cinsinden
  final DateTime timestamp;
  final String? note;
  final int? calories;

  ActivityEntry({
    required this.id,
    required this.type,
    required this.duration,
    required this.timestamp,
    this.note,
    this.calories,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type.name,
      'duration': duration,
      'timestamp': timestamp.toIso8601String(),
      'note': note,
      'calories': calories,
    };
  }

  factory ActivityEntry.fromJson(Map<String, dynamic> json) {
    return ActivityEntry(
      id: json['id'],
      type: ActivityType.values.firstWhere(
        (e) => e.name == json['type'],
        orElse: () => ActivityType.other,
      ),
      duration: json['duration'],
      timestamp: DateTime.parse(json['timestamp']),
      note: json['note'],
      calories: json['calories'],
    );
  }

  ActivityEntry copyWith({
    String? id,
    ActivityType? type,
    int? duration,
    DateTime? timestamp,
    String? note,
    int? calories,
  }) {
    return ActivityEntry(
      id: id ?? this.id,
      type: type ?? this.type,
      duration: duration ?? this.duration,
      timestamp: timestamp ?? this.timestamp,
      note: note ?? this.note,
      calories: calories ?? this.calories,
    );
  }
}
