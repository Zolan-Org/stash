class Bill {
  const Bill({
    required this.id,
    required this.name,
    required this.amount,
    required this.dueDay,
  });

  final String id;
  final String name;
  final int amount;
  final int dueDay;

  Map<String, Object> toJson() {
    return {
      'id': id,
      'name': name,
      'amount': amount,
      'dueDay': dueDay,
    };
  }

  factory Bill.fromJson(Map<String, dynamic> json) {
    return Bill(
      id: json['id'] as String,
      name: json['name'] as String,
      amount: json['amount'] as int,
      dueDay: json['dueDay'] as int,
    );
  }
}
