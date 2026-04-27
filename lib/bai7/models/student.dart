class Student {
  final int? id;
  final String name;

  Student({this.id, required this.name});

  Map<String, dynamic> toMap() => {'id': id, 'name': name};

  factory Student.fromMap(Map<String, dynamic> map) =>
      Student(id: map['id'], name: map['name']);
}
