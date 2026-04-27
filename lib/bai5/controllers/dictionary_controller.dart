import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/word.dart';
import '../utils/dictionary_database.dart';

class DictionaryController {
  final _db = DictionaryDatabase.instance;

  /// Load data from assets/dictionary.json on first run
  Future<void> initDatabase() async {
    final empty = await _db.isEmpty();
    if (!empty) return;
    try {
      final jsonStr = await rootBundle.loadString('assets/dictionary.json');
      final List data = jsonDecode(jsonStr);
      final words = data
          .map((e) => Word(word: e['word'], meaning: e['meaning']))
          .toList();
      await _db.insertAll(words);
    } catch (_) {
      // If asset not found, seed with sample data
      await _db.insertAll(_sampleWords());
    }
  }

  List<Word> _sampleWords() => [
        Word(word: 'apple', meaning: 'táo (quả)'),
        Word(word: 'book', meaning: 'sách, quyển sách'),
        Word(word: 'cat', meaning: 'mèo'),
        Word(word: 'dog', meaning: 'chó'),
        Word(word: 'elephant', meaning: 'voi'),
        Word(word: 'flower', meaning: 'hoa'),
        Word(word: 'garden', meaning: 'vườn'),
        Word(word: 'house', meaning: 'nhà'),
        Word(word: 'internet', meaning: 'mạng internet'),
        Word(word: 'journey', meaning: 'hành trình'),
        Word(word: 'knowledge', meaning: 'kiến thức'),
        Word(word: 'language', meaning: 'ngôn ngữ'),
        Word(word: 'music', meaning: 'âm nhạc'),
        Word(word: 'nature', meaning: 'thiên nhiên'),
        Word(word: 'ocean', meaning: 'đại dương'),
        Word(word: 'phone', meaning: 'điện thoại'),
        Word(word: 'quality', meaning: 'chất lượng'),
        Word(word: 'river', meaning: 'sông'),
        Word(word: 'school', meaning: 'trường học'),
        Word(word: 'teacher', meaning: 'giáo viên'),
        Word(word: 'university', meaning: 'đại học'),
        Word(word: 'village', meaning: 'làng, thôn'),
        Word(word: 'water', meaning: 'nước'),
        Word(word: 'youth', meaning: 'tuổi trẻ, thanh niên'),
        Word(word: 'zebra', meaning: 'ngựa vằn'),
      ];

  Future<List<Word>> search(String query) => _db.search(query);
}
