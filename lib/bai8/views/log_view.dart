import 'package:flutter/material.dart';
import '../controllers/activity_controller.dart';
import '../models/log_entry.dart';

class LogView extends StatefulWidget {
  const LogView({super.key});

  @override
  State<LogView> createState() => _LogViewState();
}

class _LogViewState extends State<LogView>
    with SingleTickerProviderStateMixin {
  final _controller = ActivityController();
  List<LogEntry> _dbLogs = [];
  String _fileContent = '';
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _load();
  }

  Future<void> _load() async {
    final logs = await _controller.getLogs();
    final fileContent = await _controller.getFileLogContent();
    setState(() {
      _dbLogs = logs;
      _fileContent = fileContent;
    });
  }

  Future<void> _clearLogs() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Xóa toàn bộ log'),
        content: const Text('Bạn có chắc muốn xóa hết log?'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Hủy')),
          TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Xóa', style: TextStyle(color: Colors.red))),
        ],
      ),
    );
    if (confirm == true) {
      await _controller.clearLogs();
      _load();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Nhật ký hoạt động'),
        backgroundColor: Colors.brown,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
              onPressed: _clearLogs,
              icon: const Icon(Icons.delete_sweep),
              tooltip: 'Xóa toàn bộ log'),
        ],
        bottom: TabBar(
          controller: _tabController,
          labelColor: Colors.white,
          indicatorColor: Colors.white,
          tabs: const [
            Tab(icon: Icon(Icons.storage), text: 'SQLite'),
            Tab(icon: Icon(Icons.description), text: 'File .txt'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // Tab 1: Log từ SQLite
          _dbLogs.isEmpty
              ? const Center(
                  child: Text('Chưa có log nào.',
                      style: TextStyle(color: Colors.grey)))
              : ListView.builder(
                  padding: const EdgeInsets.all(8),
                  itemCount: _dbLogs.length,
                  itemBuilder: (ctx, i) {
                    final log = _dbLogs[i];
                    return Card(
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: Colors.brown.shade100,
                          child: Text('${log.id}',
                              style: const TextStyle(
                                  color: Colors.brown, fontSize: 12)),
                        ),
                        title: Text(log.action,
                            style: const TextStyle(fontWeight: FontWeight.w500)),
                        subtitle: Text(log.time,
                            style: const TextStyle(
                                fontSize: 12, color: Colors.grey)),
                      ),
                    );
                  }),
          // Tab 2: Nội dung file .txt
          SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [
                  const Icon(Icons.insert_drive_file, color: Colors.brown),
                  const SizedBox(width: 8),
                  const Text('activity_log.txt',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  const Spacer(),
                  IconButton(
                      onPressed: _load,
                      icon: const Icon(Icons.refresh),
                      tooltip: 'Làm mới'),
                ]),
                const Divider(),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: Text(
                    _fileContent,
                    style: const TextStyle(
                        fontFamily: 'monospace', fontSize: 13, height: 1.6),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
}
