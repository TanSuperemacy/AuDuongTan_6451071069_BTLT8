class CategorizedNote {
  final int? id;
  final String title;
  final String content;
  final int categoryId;
  final String? categoryName;

  CategorizedNote({
    this.id,
    required this.title,
    required this.content,
    required this.categoryId,
    this.categoryName,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'title': title,
        'content': content,
        'categoryId': categoryId,
      };

  factory CategorizedNote.fromMap(Map<String, dynamic> map) => CategorizedNote(
        id: map['id'],
        title: map['title'],
        content: map['content'],
        categoryId: map['categoryId'],
        categoryName: map['categoryName'],
      );

  CategorizedNote copyWith({
    int? id,
    String? title,
    String? content,
    int? categoryId,
  }) =>
      CategorizedNote(
        id: id ?? this.id,
        title: title ?? this.title,
        content: content ?? this.content,
        categoryId: categoryId ?? this.categoryId,
      );
}
