import 'package:flutter/material.dart';
import '../controllers/bai2_controller.dart';
import '../models/category.dart';
import '../models/categorized_note.dart';
import 'bai2_note_form_view.dart';

class Bai2NoteListView extends StatefulWidget {
  const Bai2NoteListView({super.key});

  @override
  State<Bai2NoteListView> createState() => _Bai2NoteListViewState();
}

class _Bai2NoteListViewState extends State<Bai2NoteListView> {
  final _controller = Bai2Controller();
  List<CategorizedNote> _notes = [];
  List<Category> _categories = [];
  int? _filterCategoryId;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final notes = await _controller.getNotes(categoryId: _filterCategoryId);
    final cats = await _controller.getCategories();
    setState(() {
      _notes = notes;
      _categories = cats;
    });
  }

  void _showAddCategoryDialog() {
    final ctrl = TextEditingController();
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Thêm danh mục'),
        content: TextField(
            controller: ctrl,
            decoration: const InputDecoration(labelText: 'Tên danh mục')),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Hủy')),
          TextButton(
            onPressed: () async {
              if (ctrl.text.trim().isNotEmpty) {
                await _controller.addCategory(ctrl.text.trim());
                if (mounted) Navigator.pop(context);
                _load();
              }
            },
            child: const Text('Thêm'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ghi chú có danh mục'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
              onPressed: _showAddCategoryDialog,
              icon: const Icon(Icons.category),
              tooltip: 'Thêm danh mục'),
        ],
      ),
      body: Column(
        children: [
          // Filter bar
          Container(
            height: 48,
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: const Text('Tất cả'),
                    selected: _filterCategoryId == null,
                    onSelected: (_) {
                      setState(() => _filterCategoryId = null);
                      _load();
                    },
                  ),
                ),
                ..._categories.map((c) => Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: FilterChip(
                        label: Text(c.name),
                        selected: _filterCategoryId == c.id,
                        onSelected: (_) {
                          setState(() => _filterCategoryId = c.id);
                          _load();
                        },
                      ),
                    )),
              ],
            ),
          ),
          Expanded(
            child: _notes.isEmpty
                ? const Center(
                    child: Text('Chưa có ghi chú nào.',
                        style: TextStyle(color: Colors.grey)))
                : ListView.builder(
                    padding: const EdgeInsets.all(8),
                    itemCount: _notes.length,
                    itemBuilder: (context, i) {
                      final note = _notes[i];
                      return Card(
                        child: ListTile(
                          title: Text(note.title,
                              style: const TextStyle(fontWeight: FontWeight.bold)),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(note.content,
                                  maxLines: 1, overflow: TextOverflow.ellipsis),
                              Chip(
                                label: Text(note.categoryName ?? '',
                                    style: const TextStyle(fontSize: 11)),
                                backgroundColor: Colors.teal.shade50,
                                padding: EdgeInsets.zero,
                                visualDensity: VisualDensity.compact,
                              ),
                            ],
                          ),
                          isThreeLine: true,
                          trailing: IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () async {
                              await _controller.deleteNote(note.id!);
                              _load();
                            },
                          ),
                          onTap: () async {
                            final r = await Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => Bai2NoteFormView(note: note)),
                            );
                            if (r == true) _load();
                          },
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        onPressed: () async {
          final r = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const Bai2NoteFormView()),
          );
          if (r == true) _load();
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
