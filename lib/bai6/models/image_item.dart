class ImageItem {
  final int? id;
  final String path;

  ImageItem({this.id, required this.path});

  Map<String, dynamic> toMap() => {'id': id, 'path': path};

  factory ImageItem.fromMap(Map<String, dynamic> map) =>
      ImageItem(id: map['id'], path: map['path']);
}
