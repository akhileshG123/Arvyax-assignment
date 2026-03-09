import 'package:hive_flutter/hive_flutter.dart';
import '../models/journal_entry.dart';

class JournalRepository {
  static const String _boxName = 'journal_entries';

  Box<JournalEntry>? _box;

  Future<void> init() async {
    _box = await Hive.openBox<JournalEntry>(_boxName);
  }

  Box<JournalEntry> get _openBox {
    if (_box == null || !_box!.isOpen) {
      throw StateError('Journal box is not open. Call init() first.');
    }
    return _box!;
  }

  Future<void> saveEntry(JournalEntry entry) async {
    await _openBox.put(entry.id, entry);
  }

  List<JournalEntry> getAllEntries() {
    final entries = _openBox.values.toList();
    entries.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return entries;
  }

  JournalEntry? getEntryById(String id) {
    return _openBox.get(id);
  }

  Future<void> deleteEntry(String id) async {
    await _openBox.delete(id);
  }
}
