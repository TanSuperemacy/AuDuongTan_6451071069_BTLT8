class Activity {
  final int? id;
  final String title;
  final String description;

  Activity({this.id, required this.title, required this.description});

  Map<String, dynamic> toMap() =>
      {'id': id, 'title': title, 'description': description};

  factory Activity.fromMap(Map<String, dynamic> map) => Activity(
        id: map['id'],
        title: map['title'],
        description: map['description'],
      );

  Activity copyWith({int? id, String? title, String? description}) => Activity(
        id: id ?? this.id,
        title: title ?? this.title,
        description: description ?? this.description,
      );
}
