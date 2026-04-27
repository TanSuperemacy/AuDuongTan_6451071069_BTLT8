import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/student.dart';
import '../models/course.dart';
import '../models/enrollment.dart';

class Bai7Database {
  static final Bai7Database instance = Bai7Database._init();
  static Database? _database;
  Bai7Database._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('bai7.db');
    return _database!;
  }

  Future<Database> _initDB(String fp) async {
    final dbPath = await getDatabasesPath();
    return await openDatabase(join(dbPath, fp), version: 1, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''CREATE TABLE students (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      name TEXT NOT NULL
    )''');
    await db.execute('''CREATE TABLE courses (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      name TEXT NOT NULL
    )''');
    await db.execute('''CREATE TABLE enrollments (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      studentId INTEGER NOT NULL,
      courseId INTEGER NOT NULL,
      FOREIGN KEY (studentId) REFERENCES students(id),
      FOREIGN KEY (courseId) REFERENCES courses(id),
      UNIQUE(studentId, courseId)
    )''');
  }

  // Students
  Future<List<Student>> getStudents() async {
    final db = await database;
    final r = await db.query('students', orderBy: 'name');
    return r.map((m) => Student.fromMap(m)).toList();
  }

  Future<Student> insertStudent(Student s) async {
    final db = await database;
    final id = await db.insert('students', s.toMap());
    return Student(id: id, name: s.name);
  }

  Future<int> deleteStudent(int id) async {
    final db = await database;
    await db.delete('enrollments', where: 'studentId=?', whereArgs: [id]);
    return db.delete('students', where: 'id=?', whereArgs: [id]);
  }

  // Courses
  Future<List<Course>> getCourses() async {
    final db = await database;
    final r = await db.query('courses', orderBy: 'name');
    return r.map((m) => Course.fromMap(m)).toList();
  }

  Future<Course> insertCourse(Course c) async {
    final db = await database;
    final id = await db.insert('courses', c.toMap());
    return Course(id: id, name: c.name);
  }

  Future<int> deleteCourse(int id) async {
    final db = await database;
    await db.delete('enrollments', where: 'courseId=?', whereArgs: [id]);
    return db.delete('courses', where: 'id=?', whereArgs: [id]);
  }

  // Enrollments
  Future<List<int>> getEnrolledCourseIds(int studentId) async {
    final db = await database;
    final r = await db.query('enrollments',
        where: 'studentId=?', whereArgs: [studentId]);
    return r.map((m) => m['courseId'] as int).toList();
  }

  Future<List<Course>> getCoursesForStudent(int studentId) async {
    final db = await database;
    final r = await db.rawQuery('''
      SELECT courses.* FROM courses
      INNER JOIN enrollments ON courses.id = enrollments.courseId
      WHERE enrollments.studentId = ?
      ORDER BY courses.name
    ''', [studentId]);
    return r.map((m) => Course.fromMap(m)).toList();
  }

  Future<void> enroll(int studentId, int courseId) async {
    final db = await database;
    await db.insert(
      'enrollments',
      Enrollment(studentId: studentId, courseId: courseId).toMap(),
      conflictAlgorithm: ConflictAlgorithm.ignore,
    );
  }

  Future<void> unenroll(int studentId, int courseId) async {
    final db = await database;
    await db.delete('enrollments',
        where: 'studentId=? AND courseId=?', whereArgs: [studentId, courseId]);
  }
}
