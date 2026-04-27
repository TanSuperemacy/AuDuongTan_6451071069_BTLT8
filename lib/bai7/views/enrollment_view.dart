import 'package:flutter/material.dart';
import '../controllers/bai7_controller.dart';
import '../models/course.dart';
import '../models/student.dart';

class EnrollmentView extends StatefulWidget {
  final Student student;
  const EnrollmentView({super.key, required this.student});

  @override
  State<EnrollmentView> createState() => _EnrollmentViewState();
}

class _EnrollmentViewState extends State<EnrollmentView> {
  final _controller = Bai7Controller();
  List<Course> _allCourses = [];
  Set<int> _enrolledIds = {};

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final courses = await _controller.getCourses();
    final ids = await _controller.getEnrolledCourseIds(widget.student.id!);
    setState(() {
      _allCourses = courses;
      _enrolledIds = ids.toSet();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Đăng ký môn: ${widget.student.name}'),
        backgroundColor: Colors.cyan,
        foregroundColor: Colors.white,
      ),
      body: _allCourses.isEmpty
          ? const Center(child: Text('Chưa có môn học nào.'))
          : ListView.builder(
              itemCount: _allCourses.length,
              itemBuilder: (ctx, i) {
                final course = _allCourses[i];
                final enrolled = _enrolledIds.contains(course.id);
                return CheckboxListTile(
                  value: enrolled,
                  title: Text(course.name),
                  subtitle: Text(enrolled ? 'Đã đăng ký' : 'Chưa đăng ký'),
                  activeColor: Colors.cyan,
                  onChanged: (val) async {
                    if (val == true) {
                      await _controller.enroll(widget.student.id!, course.id!);
                    } else {
                      await _controller.unenroll(widget.student.id!, course.id!);
                    }
                    _load();
                  },
                );
              },
            ),
    );
  }
}
