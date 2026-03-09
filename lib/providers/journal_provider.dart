import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';
import '../data/models/journal_entry.dart';
import '../data/repositories/journal_repository.dart';

class JournalProvider extends ChangeNotifier {
  final JournalRepository _repository;
  final _uuid = const Uuid();

  JournalProvider(this._repository);

  List<JournalEntry> _entries = [];
  bool _isLoading = false;
  String? _error;

  List<JournalEntry> get entries => _entries;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isEmpty => _entries.isEmpty;

  Future<void> init() async {
    _isLoading = true;
    notifyListeners();
    try {
      await _repository.init();
      _entries = _repository.getAllEntries();
    } catch (e) {
      _error = 'Failed to load journal entries.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> saveEntry({
    required String ambienceId,
    required String ambienceTitle,
    required String mood,
    required String content,
  }) async {
    final entry = JournalEntry(
      id: _uuid.v4(),
      ambienceId: ambienceId,
      ambienceTitle: ambienceTitle,
      mood: mood,
      content: content,
      createdAt: DateTime.now(),
    );

    await _repository.saveEntry(entry);
    _entries = _repository.getAllEntries();
    notifyListeners();
  }

  Future<void> deleteEntry(String id) async {
    await _repository.deleteEntry(id);
    _entries = _repository.getAllEntries();
    notifyListeners();
  }

  JournalEntry? getEntryById(String id) {
    return _repository.getEntryById(id);
  }
}
