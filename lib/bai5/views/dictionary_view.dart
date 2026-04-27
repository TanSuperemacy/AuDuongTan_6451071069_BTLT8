import 'package:flutter/material.dart';
import '../controllers/dictionary_controller.dart';
import '../models/word.dart';

class DictionaryView extends StatefulWidget {
  const DictionaryView({super.key});

  @override
  State<DictionaryView> createState() => _DictionaryViewState();
}

class _DictionaryViewState extends State<DictionaryView> {
  final _controller = DictionaryController();
  final _searchCtrl = TextEditingController();
  List<Word> _results = [];
  bool _initializing = true;

  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    await _controller.initDatabase();
    setState(() => _initializing = false);
    _search('');
  }

  Future<void> _search(String q) async {
    final results = await _controller.search(q);
    setState(() => _results = results);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Từ điển offline'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: _initializing
          ? const Center(child: CircularProgressIndicator())
          : Column(children: [
              Padding(
                padding: const EdgeInsets.all(12),
                child: TextField(
                  controller: _searchCtrl,
                  onChanged: _search,
                  decoration: InputDecoration(
                    hintText: 'Nhập từ cần tìm...',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: _searchCtrl.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              _searchCtrl.clear();
                              _search('');
                            })
                        : null,
                    border: const OutlineInputBorder(),
                  ),
                ),
              ),
              Expanded(
                child: _results.isEmpty
                    ? const Center(
                        child: Text('Không tìm thấy từ nào.',
                            style: TextStyle(color: Colors.grey)))
                    : ListView.builder(
                        itemCount: _results.length,
                        itemBuilder: (ctx, i) {
                          final word = _results[i];
                          return ListTile(
                            leading: CircleAvatar(
                              backgroundColor: Colors.green.shade100,
                              child: Text(word.word[0].toUpperCase(),
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.green)),
                            ),
                            title: Text(word.word,
                                style: const TextStyle(fontWeight: FontWeight.bold)),
                            subtitle: Text(word.meaning),
                          );
                        }),
              ),
            ]),
    );
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }
}
