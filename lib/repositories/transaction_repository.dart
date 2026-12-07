import '../database/database_helper.dart';
import '../models/transaction_model.dart';

class FinancialSummary {
  final double totalIncome;
  final double totalExpense;
  const FinancialSummary(this.totalIncome, this.totalExpense);

  /// Saldo = Total Pemasukan - Total Pengeluaran
  double get balance => totalIncome - totalExpense;

  static FinancialSummary fromTransactions(List<TransactionModel> list) {
    double income = 0, expense = 0;
    for (final t in list) {
      t.isIncome ? income += t.amount : expense += t.amount;
    }
    return FinancialSummary(income, expense);
  }
}

/// Bridge between UI and database (NFR-05).
class TransactionRepository {
  final DatabaseHelper _helper = DatabaseHelper.instance;

  Future<int> insert(TransactionModel t) async {
    final db = await _helper.database;
    return db.insert(DatabaseHelper.tableName, t.toMap());
  }

  Future<List<TransactionModel>> getAll() async {
    final db = await _helper.database;
    final rows = await db.query(
      DatabaseHelper.tableName,
      orderBy: 'date DESC, id DESC',
    );
    return rows.map(TransactionModel.fromMap).toList();
  }

  Future<int> update(TransactionModel t) async {
    final db = await _helper.database;
    return db.update(
      DatabaseHelper.tableName,
      t.toMap(),
      where: 'id = ?',
      whereArgs: [t.id],
    );
  }

  Future<int> delete(int id) async {
    final db = await _helper.database;
    return db.delete(DatabaseHelper.tableName, where: 'id = ?', whereArgs: [id]);
  }
}
