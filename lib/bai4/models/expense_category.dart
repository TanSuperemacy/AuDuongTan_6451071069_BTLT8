class ExpenseCategory {
  final int? id;
  final String name;
  double total;

  ExpenseCategory({this.id, required this.name, this.total = 0});

  Map<String, dynamic> toMap() => {'id': id, 'name': name};

  factory ExpenseCategory.fromMap(Map<String, dynamic> map) =>
      ExpenseCategory(
        id: map['id'],
        name: map['name'],
        total: (map['total'] as num?)?.toDouble() ?? 0,
      );
}
