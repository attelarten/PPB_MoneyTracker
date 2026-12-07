class TransactionType {
  static const income = 'Income';
  static const expense = 'Expense';
}

class TransactionCategories {
  static const income = ['Uang Saku', 'Gaji', 'Beasiswa', 'Lainnya'];
  static const expense = [
    'Makanan',
    'Transport',
    'Pendidikan',
    'Hiburan',
    'Belanja',
    'Lainnya',
  ];

  static List<String> forType(String type) =>
      type == TransactionType.income ? income : expense;
}

class TransactionModel {
  final int? id;
  final String title;
  final String type; // Income / Expense
  final String category;
  final double amount;
  final DateTime date;
  final String? note;

  const TransactionModel({
    this.id,
    required this.title,
    required this.type,
    required this.category,
    required this.amount,
    required this.date,
    this.note,
  });

  bool get isIncome => type == TransactionType.income;

  Map<String, dynamic> toMap() => {
        if (id != null) 'id': id,
        'title': title,
        'type': type,
        'category': category,
        'amount': amount,
        'date': date.toIso8601String(),
        'note': note,
      };

  factory TransactionModel.fromMap(Map<String, dynamic> map) =>
      TransactionModel(
        id: map['id'] as int?,
        title: map['title'] as String,
        type: map['type'] as String,
        category: map['category'] as String,
        amount: (map['amount'] as num).toDouble(),
        date: DateTime.parse(map['date'] as String),
        note: map['note'] as String?,
      );
}
