import 'package:flutter/material.dart';
import '../controllers/bai7_controller.dart';
import '../models/course.dart';
import '../models/student.dart';
import 'enrollment_view.dart';

class StudentCourseView extends StatefulWidget {
  const StudentCourseView({super.key});

  @override
  State<StudentCourseView> createState() => _StudentCourseViewState();
}

class _StudentCourseViewState extends State<StudentCourseView>
    with SingleTickerProviderStateMixin {
  final _controller = Bai7Controller();
  List<Student> _students = [];
  List<Course> _courses = [];
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _load();
  }

  Future<void> _load() async {
    final students = await _controller.getStudents();
    final courses = await _controller.getCourses();
    setState(() {
      _students = students;
      _courses = courses;
    });
  }

  void _showAddDialog(bool isStudent) {
    final ctrl = TextEditingController();
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(isStudent ? 'Thêm sinh viên' : 'Thêm môn học'),
        content: TextField(
            controller: ctrl,
            decoration: InputDecoration(
                labelText: isStudent ? 'Tên sinh viên' : 'Tên môn học')),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context), child: const Text('Hủy')),
          TextButton(
            onPressed: () async {
              final name = ctrl.text.trim();
              if (name.isNotEmpty) {
                if (isStudent) {
                  await _controller.addStudent(name);
                } else {
                  await _controller.addCourse(name);
                }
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
        title: const Text('Quản lý sinh viên - môn học'),
        backgroundColor: Colors.cyan,
        foregroundColor: Colors.white,
        bottom: TabBar(
          controller: _tabController,
          labelColor: Colors.white,
          indicatorColor: Colors.white,
          tabs: const [
            Tab(icon: Icon(Icons.people), text: 'Sinh viên'),
            Tab(icon: Icon(Icons.book), text: 'Môn học'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // Students tab
          _students.isEmpty
              ? const Center(child: Text('Chưa có sinh viên nào.'))
              : ListView.builder(
                  itemCount: _students.length,
                  itemBuilder: (ctx, i) {
                    final s = _students[i];
                    return ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Colors.cyan.shade100,
                        child: Text(s.name[0].toUpperCase(),
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, color: Colors.cyan)),
                      ),
                      title: Text(s.name),
                      subtitle: const Text('Nhấn để xem/đăng ký môn học'),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () async {
                          await _controller.deleteStudent(s.id!);
                          _load();
                        },
                      ),
                      onTap: () async {
                        await Navigator.push(
                          ctx,
                          MaterialPageRoute(
                              builder: (_) => EnrollmentView(student: s)),
                        );
                      },
                    );
                  }),
          // Courses tab
          _courses.isEmpty
              ? const Center(child: Text('Chưa có môn học nào.'))
              : ListView.builder(
                  itemCount: _courses.length,
                  itemBuilder: (ctx, i) {
                    final c = _courses[i];
                    return ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Colors.cyan.shade100,
                        child: const Icon(Icons.book, color: Colors.cyan),
                      ),
                      title: Text(c.name),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () async {
                          await _controller.deleteCourse(c.id!);
                          _load();
                        },
                      ),
                    );
                  }),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.cyan,
        foregroundColor: Colors.white,
        onPressed: () => _showAddDialog(_tabController.index == 0),
        child: const Icon(Icons.add),
      ),
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
}
