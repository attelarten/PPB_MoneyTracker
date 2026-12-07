import 'package:flutter/material.dart';

import '../models/transaction_model.dart';
import '../repositories/transaction_repository.dart';
import '../utils/formatters.dart';
import '../widgets/summary_card.dart';

class SummaryPage extends StatefulWidget {
  const SummaryPage({super.key});

  @override
  State<SummaryPage> createState() => _SummaryPageState();
}

class _SummaryPageState extends State<SummaryPage> {
  final _repo = TransactionRepository();
  List<TransactionModel> _transactions = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _repo.getAll().then((data) {
      if (!mounted) return;
      setState(() {
        _transactions = data;
        _loading = false;
      });
    });
  }

  Map<String, double> _byCategory(String type) {
    final map = <String, double>{};
    for (final t in _transactions.where((t) => t.type == type)) {
      map[t.category] = (map[t.category] ?? 0) + t.amount;
    }
    return Map.fromEntries(
        map.entries.toList()..sort((a, b) => b.value.compareTo(a.value)));
  }

  Widget _categorySection(String title, String type, Color color, double total) {
    final data = _byCategory(type);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        if (data.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 8),
            child: Text('Belum ada data.'),
          )
        else
          ...data.entries.map((e) {
            final pct = total == 0 ? 0.0 : e.value / total;
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(e.key),
                      Text('${Fmt.money(e.value)} (${(pct * 100).toStringAsFixed(0)}%)'),
                    ],
                  ),
                  const SizedBox(height: 4),
                  LinearProgressIndicator(
                    value: pct,
                    color: color,
                    backgroundColor: color.withOpacity(0.15),
                    minHeight: 8,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ],
              ),
            );
          }),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = FinancialSummary.fromTransactions(_transactions);

    return Scaffold(
      appBar: AppBar(title: const Text('Ringkasan Keuangan')),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                SummaryCard(
                  label: 'Saldo Akhir',
                  amount: s.balance,
                  color: Theme.of(context).colorScheme.primary,
                  icon: Icons.account_balance_wallet,
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: SummaryCard(
                        label: 'Total Pemasukan',
                        amount: s.totalIncome,
                        color: AppColors.income,
                        icon: Icons.arrow_downward,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: SummaryCard(
                        label: 'Total Pengeluaran',
                        amount: s.totalExpense,
                        color: AppColors.expense,
                        icon: Icons.arrow_upward,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                _categorySection('Pengeluaran per Kategori',
                    TransactionType.expense, AppColors.expense, s.totalExpense),
                const SizedBox(height: 24),
                _categorySection('Pemasukan per Kategori',
                    TransactionType.income, AppColors.income, s.totalIncome),
              ],
            ),
    );
  }
}
