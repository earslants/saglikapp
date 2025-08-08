class WaterEntry {
  final String id;
  final double amount; // ml cinsinden
  final DateTime timestamp;
  final String? note;

  WaterEntry({
    required this.id,
    required this.amount,
    required this.timestamp,
    this.note,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'amount': amount,
      'timestamp': timestamp.toIso8601String(),
      'note': note,
    };
  }

  factory WaterEntry.fromJson(Map<String, dynamic> json) {
    return WaterEntry(
      id: json['id'],
      amount: json['amount'].toDouble(),
      timestamp: DateTime.parse(json['timestamp']),
      note: json['note'],
    );
  }

  WaterEntry copyWith({
    String? id,
    double? amount,
    DateTime? timestamp,
    String? note,
  }) {
    return WaterEntry(
      id: id ?? this.id,
      amount: amount ?? this.amount,
      timestamp: timestamp ?? this.timestamp,
      note: note ?? this.note,
    );
  }
}
