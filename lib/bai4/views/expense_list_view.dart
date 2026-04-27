import 'package:flutter/material.dart';
import '../controllers/expense_controller.dart';
import '../models/expense.dart';
import '../models/expense_category.dart';
import 'expense_form_view.dart';

class ExpenseListView extends StatefulWidget {
  const ExpenseListView({super.key});

  @override
  State<ExpenseListView> createState() => _ExpenseListViewState();
}

class _ExpenseListViewState extends State<ExpenseListView> {
  final _controller = ExpenseController();
  List<Expense> _expenses = [];
  List<ExpenseCategory> _totals = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final expenses = await _controller.getExpenses();
    final totals = await _controller.getCategoryTotals();
    setState(() {
      _expenses = expenses;
      _totals = totals;
    });
  }

  double get _grandTotal => _expenses.fold(0, (s, e) => s + e.amount);

  String _formatMoney(double v) =>
      v.toStringAsFixed(0).replaceAllMapped(
          RegExp(r'\B(?=(\d{3})+(?!\d))'), (_) => '.');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Quản lý chi tiêu'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Column(children: [
        // Summary card
        Container(
          margin: const EdgeInsets.all(12),
          child: Card(
            color: Colors.deepPurple.shade50,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Tổng chi tiêu: ${_formatMoney(_grandTotal)} đ',
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                ..._totals.where((t) => t.total > 0).map((t) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 2),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(t.name),
                          Text('${_formatMoney(t.total)} đ',
                              style: const TextStyle(color: Colors.deepPurple)),
                        ],
                      ),
                    )),
              ]),
            ),
          ),
        ),
        Expanded(
          child: _expenses.isEmpty
              ? const Center(
                  child: Text('Chưa có chi tiêu nào.',
                      style: TextStyle(color: Colors.grey)))
              : ListView.builder(
                  itemCount: _expenses.length,
                  itemBuilder: (ctx, i) {
                    final e = _expenses[i];
                    return Card(
                      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: Colors.deepPurple.shade100,
                          child: const Icon(Icons.receipt, color: Colors.deepPurple),
                        ),
                        title: Text('${_formatMoney(e.amount)} đ',
                            style: const TextStyle(fontWeight: FontWeight.bold)),
                        subtitle: Text('${e.categoryName} • ${e.note}'),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.edit, color: Colors.deepPurple),
                              onPressed: () async {
                                final r = await Navigator.push(ctx,
                                    MaterialPageRoute(
                                        builder: (_) => ExpenseFormView(expense: e)));
                                if (r == true) _load();
                              },
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () async {
                                await _controller.deleteExpense(e.id!);
                                _load();
                              },
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
        ),
      ]),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        onPressed: () async {
          final r = await Navigator.push(context,
              MaterialPageRoute(builder: (_) => const ExpenseFormView()));
          if (r == true) _load();
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
