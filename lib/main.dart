import 'package:flutter/material.dart';
// import 'bai1/apps/bai1_app.dart';
import 'bai2/apps/bai2_app.dart';
import 'bai3/apps/bai3_app.dart';
import 'bai4/apps/bai4_app.dart';
import 'bai5/apps/bai5_app.dart';
import 'bai6/apps/bai6_app.dart';
import 'bai7/apps/bai7_app.dart';
import 'bai8/apps/bai8_app.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bài tập Chương 11',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueGrey),
        useMaterial3: true,
      ),
      home: const MenuScreen(),
    );
  }
}

class _MenuItem {
  final String label;
  final String description;
  final Color color;
  final IconData icon;
  final Widget page;

  const _MenuItem({
    required this.label,
    required this.description,
    required this.color,
    required this.icon,
    required this.page,
  });
}

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  static final List<_MenuItem> _items = [
    _MenuItem(
      label: 'Bài 8',
      description: 'Bai 8\n(SQLite CRUD)',
      color: Colors.indigo,
      icon: Icons.note_alt,
      page: Bai8App(),
    ),
    _MenuItem(
      label: 'Bài 2',
      description: 'Ghi chú có danh mục\n(SQLite + Foreign Key)',
      color: Colors.teal,
      icon: Icons.category,
      page: Bai2App(),
    ),
    _MenuItem(
      label: 'Bài 3',
      description: 'To-do List\n(SQLite + File JSON)',
      color: Colors.orange,
      icon: Icons.checklist,
      page: Bai3App(),
    ),
    _MenuItem(
      label: 'Bài 4',
      description: 'Quản lý chi tiêu\n(SQLite nhiều bảng)',
      color: Colors.deepPurple,
      icon: Icons.account_balance_wallet,
      page: Bai4App(),
    ),
    _MenuItem(
      label: 'Bài 5',
      description: 'Từ điển offline\n(JSON + SQLite)',
      color: Colors.green,
      icon: Icons.menu_book,
      page: Bai5App(),
    ),
    _MenuItem(
      label: 'Bài 6',
      description: 'Lưu ảnh offline\n(File + SQLite)',
      color: Colors.pink,
      icon: Icons.photo_library,
      page: Bai6App(),
    ),
    _MenuItem(
      label: 'Bài 7',
      description: 'Sinh viên - Môn học\n(Quan hệ nhiều-nhiều)',
      color: Colors.cyan,
      icon: Icons.school,
      page: Bai7App(),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text('Bài tập Chương 11'),
        centerTitle: true,
        backgroundColor: Colors.blueGrey.shade800,
        foregroundColor: Colors.white,
        elevation: 4,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Chọn bài tập:',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.blueGrey,
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.separated(
                itemCount: _items.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  final item = _items[index];
                  return _MenuCard(item: item);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MenuCard extends StatelessWidget {
  final _MenuItem item;
  const _MenuCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => MaterialApp(
                debugShowCheckedModeBanner: false,
                theme: ThemeData(useMaterial3: true),
                home: item.page,
              ),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: item.color,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(item.icon, color: Colors.white, size: 28),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.label,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: item.color,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      item.description,
                      style: const TextStyle(
                          fontSize: 13, color: Colors.black54, height: 1.4),
                    ),
                  ],
                ),
              ),
              Icon(Icons.arrow_forward_ios,
                  size: 16, color: Colors.grey.shade400),
            ],
          ),
        ),
      ),
    );
  }
}
