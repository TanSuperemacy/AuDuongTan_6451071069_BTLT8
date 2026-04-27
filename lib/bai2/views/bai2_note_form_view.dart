import 'package:flutter/material.dart';
import '../controllers/bai2_controller.dart';
import '../models/category.dart';
import '../models/categorized_note.dart';

class Bai2NoteFormView extends StatefulWidget {
  final CategorizedNote? note;
  const Bai2NoteFormView({super.key, this.note});

  @override
  State<Bai2NoteFormView> createState() => _Bai2NoteFormViewState();
}

class _Bai2NoteFormViewState extends State<Bai2NoteFormView> {
  final _titleCtrl = TextEditingController();
  final _contentCtrl = TextEditingController();
  final _controller = Bai2Controller();
  List<Category> _categories = [];
  int? _selectedCategoryId;

  @override
  void initState() {
    super.initState();
    _loadCategories();
    if (widget.note != null) {
      _titleCtrl.text = widget.note!.title;
      _contentCtrl.text = widget.note!.content;
      _selectedCategoryId = widget.note!.categoryId;
    }
  }

  Future<void> _loadCategories() async {
    final cats = await _controller.getCategories();
    setState(() {
      _categories = cats;
      if (_selectedCategoryId == null && cats.isNotEmpty) {
        _selectedCategoryId = cats.first.id;
      }
    });
  }

  Future<void> _save() async {
    final title = _titleCtrl.text.trim();
    final content = _contentCtrl.text.trim();
    if (title.isEmpty || _selectedCategoryId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Vui lòng nhập tiêu đề và chọn danh mục')),
      );
      return;
    }
    if (widget.note == null) {
      await _controller.addNote(title, content, _selectedCategoryId!);
    } else {
      await _controller.updateNote(
        widget.note!.copyWith(
            title: title, content: content, categoryId: _selectedCategoryId),
      );
    }
    if (mounted) Navigator.pop(context, true);
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _contentCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.note == null ? 'Thêm ghi chú' : 'Chỉnh sửa'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _titleCtrl,
              decoration: const InputDecoration(
                  labelText: 'Tiêu đề', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<int>(
              value: _selectedCategoryId,
              decoration: const InputDecoration(
                  labelText: 'Danh mục', border: OutlineInputBorder()),
              items: _categories
                  .map((c) => DropdownMenuItem(value: c.id, child: Text(c.name)))
                  .toList(),
              onChanged: (v) => setState(() => _selectedCategoryId = v),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: TextField(
                controller: _contentCtrl,
                maxLines: null,
                expands: true,
                textAlignVertical: TextAlignVertical.top,
                decoration: const InputDecoration(
                    labelText: 'Nội dung',
                    border: OutlineInputBorder(),
                    alignLabelWithHint: true),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _save,
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14)),
                child: const Text('Lưu'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
