import 'package:flutter/material.dart';
import '../controllers/expense_controller.dart';
import '../models/expense.dart';
import '../models/expense_category.dart';

class ExpenseFormView extends StatefulWidget {
  final Expense? expense;
  const ExpenseFormView({super.key, this.expense});

  @override
  State<ExpenseFormView> createState() => _ExpenseFormViewState();
}

class _ExpenseFormViewState extends State<ExpenseFormView> {
  final _amountCtrl = TextEditingController();
  final _noteCtrl = TextEditingController();
  final _controller = ExpenseController();
  List<ExpenseCategory> _categories = [];
  int? _selectedCatId;

  @override
  void initState() {
    super.initState();
    _loadCats();
    if (widget.expense != null) {
      _amountCtrl.text = widget.expense!.amount.toString();
      _noteCtrl.text = widget.expense!.note;
      _selectedCatId = widget.expense!.categoryId;
    }
  }

  Future<void> _loadCats() async {
    final cats = await _controller.getCategories();
    setState(() {
      _categories = cats;
      _selectedCatId ??= cats.isNotEmpty ? cats.first.id : null;
    });
  }

  Future<void> _save() async {
    final amount = double.tryParse(_amountCtrl.text.trim());
    if (amount == null || amount <= 0 || _selectedCatId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Nhập số tiền hợp lệ và chọn danh mục')));
      return;
    }
    if (widget.expense == null) {
      await _controller.addExpense(amount, _noteCtrl.text.trim(), _selectedCatId!);
    } else {
      await _controller.updateExpense(
        widget.expense!.copyWith(amount: amount, note: _noteCtrl.text.trim(), categoryId: _selectedCatId));
    }
    if (mounted) Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.expense == null ? 'Thêm chi tiêu' : 'Chỉnh sửa'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          TextFormField(
            controller: _amountCtrl,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Số tiền (VND)',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.attach_money),
            ),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<int>(
            value: _selectedCatId,
            decoration: const InputDecoration(labelText: 'Danh mục', border: OutlineInputBorder()),
            items: _categories
                .map((c) => DropdownMenuItem(value: c.id, child: Text(c.name)))
                .toList(),
            onChanged: (v) => setState(() => _selectedCatId = v),
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _noteCtrl,
            decoration: const InputDecoration(
                labelText: 'Ghi chú', border: OutlineInputBorder()),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _save,
              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14)),
              child: const Text('Lưu'),
            ),
          ),
        ]),
      ),
    );
  }
}
