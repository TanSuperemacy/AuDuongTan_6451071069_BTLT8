import '../models/student.dart';
import '../models/course.dart';
import '../utils/bai7_database.dart';

class Bai7Controller {
  final _db = Bai7Database.instance;

  Future<List<Student>> getStudents() => _db.getStudents();
  Future<Student> addStudent(String name) => _db.insertStudent(Student(name: name));
  Future<void> deleteStudent(int id) => _db.deleteStudent(id);

  Future<List<Course>> getCourses() => _db.getCourses();
  Future<Course> addCourse(String name) => _db.insertCourse(Course(name: name));
  Future<void> deleteCourse(int id) => _db.deleteCourse(id);

  Future<List<Course>> getCoursesForStudent(int studentId) =>
      _db.getCoursesForStudent(studentId);

  Future<List<int>> getEnrolledCourseIds(int studentId) =>
      _db.getEnrolledCourseIds(studentId);

  Future<void> enroll(int studentId, int courseId) =>
      _db.enroll(studentId, courseId);

  Future<void> unenroll(int studentId, int courseId) =>
      _db.unenroll(studentId, courseId);
}
