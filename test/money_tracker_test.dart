import 'package:flutter_test/flutter_test.dart';
import 'package:money_tracker/models/transaction_model.dart';
import 'package:money_tracker/repositories/transaction_repository.dart';

TransactionModel _t(String type, double amount) => TransactionModel(
      title: 'x',
      type: type,
      category: 'Lainnya',
      amount: amount,
      date: DateTime(2026, 1, 1),
    );

void main() {
  test('TC-08: balance = income - expense', () {
    final s = FinancialSummary.fromTransactions([
      _t(TransactionType.income, 1000000),
      _t(TransactionType.expense, 250000),
      _t(TransactionType.expense, 100000),
    ]);
    expect(s.totalIncome, 1000000);
    expect(s.totalExpense, 350000);
    expect(s.balance, 650000);
  });

  test('model map round-trip', () {
    final original = TransactionModel(
      id: 1,
      title: 'Makan siang',
      type: TransactionType.expense,
      category: 'Makanan',
      amount: 15000,
      date: DateTime(2026, 5, 1),
      note: 'warteg',
    );
    final copy = TransactionModel.fromMap(original.toMap());
    expect(copy.title, original.title);
    expect(copy.amount, original.amount);
    expect(copy.date, original.date);
    expect(copy.note, 'warteg');
  });
}
