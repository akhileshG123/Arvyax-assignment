import 'package:flutter/foundation.dart';
import '../data/models/ambience.dart';
import '../data/repositories/ambience_repository.dart';

class AmbienceProvider extends ChangeNotifier {
  final AmbienceRepository _repository;

  AmbienceProvider(this._repository);

  List<Ambience> _ambiences = [];
  List<Ambience> _filteredAmbiences = [];
  bool _isLoading = false;
  String? _error;
  String _searchQuery = '';
  String? _selectedTag;

  List<Ambience> get ambiences => _filteredAmbiences;
  bool get isLoading => _isLoading;
  String? get error => _error;
  String get searchQuery => _searchQuery;
  String? get selectedTag => _selectedTag;
  bool get hasFilters => _searchQuery.isNotEmpty || _selectedTag != null;

  static const List<String> tags = ['All', 'Focus', 'Calm', 'Sleep', 'Reset'];

  Future<void> loadAmbiences() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _ambiences = await _repository.getAmbiences();
      _applyFilters();
    } catch (e) {
      _error = 'Failed to load ambiences. Please try again.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    _applyFilters();
    notifyListeners();
  }

  void setTagFilter(String? tag) {
    // 'All' or tapping the already-selected tag both clear the filter
    if (tag == 'All' || _selectedTag == tag) {
      _selectedTag = null;
    } else {
      _selectedTag = tag;
    }
    _applyFilters();
    notifyListeners();
  }

  void clearFilters() {
    _searchQuery = '';
    _selectedTag = null;
    _applyFilters();
    notifyListeners();
  }

  void _applyFilters() {
    _filteredAmbiences = _ambiences.where((a) {
      final matchesSearch = _searchQuery.isEmpty ||
          a.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          a.tag.toLowerCase().contains(_searchQuery.toLowerCase());
      final matchesTag = _selectedTag == null || a.tag == _selectedTag;
      return matchesSearch && matchesTag;
    }).toList();
  }
}