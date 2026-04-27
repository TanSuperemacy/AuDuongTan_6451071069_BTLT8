import 'dart:io';
import 'dart:typed_data';
import 'package:path_provider/path_provider.dart';
import 'package:image_picker/image_picker.dart';
import '../models/image_item.dart';
import '../utils/image_database.dart';

class ImageController {
  final _db = ImageDatabase.instance;
  final _picker = ImagePicker();

  Future<List<ImageItem>> getImages() => _db.getAll();

  Future<ImageItem?> pickAndSaveImage() async {
    final xFile = await _picker.pickImage(source: ImageSource.gallery);
    if (xFile == null) return null;
    final dir = await getApplicationDocumentsDirectory();
    final fileName = 'img_${DateTime.now().millisecondsSinceEpoch}.jpg';
    final destPath = '${dir.path}/$fileName';
    await File(xFile.path).copy(destPath);
    return _db.insert(ImageItem(path: destPath));
  }

  /// Simulate saving image from byte data (for demo purposes)
  Future<ImageItem> saveImageBytes(Uint8List bytes, String name) async {
    final dir = await getApplicationDocumentsDirectory();
    final path = '${dir.path}/$name';
    await File(path).writeAsBytes(bytes);
    return _db.insert(ImageItem(path: path));
  }

  Future<void> deleteImage(ImageItem img) async {
    await _db.delete(img.id!);
    final file = File(img.path);
    if (await file.exists()) await file.delete();
  }
}
