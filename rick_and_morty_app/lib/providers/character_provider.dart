import 'package:flutter/material.dart';
import '../models/character.dart';
import '../services/api_service.dart';
import '../services/favorites_service.dart';

class CharacterProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();
  final FavoritesService _favoritesService = FavoritesService();

  List<Character> _characters = [];
  Set<int> _favoriteIds = {};
  bool _isLoading = false;
  bool _hasMore = true;
  int _currentPage = 1;
  int _totalPages = 1;
  String? _error;

  List<Character> get characters => _characters;
  Set<int> get favoriteIds => _favoriteIds;
  bool get isLoading => _isLoading;
  bool get hasMore => _hasMore;
  String? get error => _error;

  List<Character> get favorites =>
      _characters.where((c) => _favoriteIds.contains(c.id)).toList();

  Future<void> loadInitialData() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // Load favorites first
      _favoriteIds = await _favoritesService.getFavoriteIds();

      // Load first page of characters
      final result = await _apiService.getCharacters(page: 1);
      _characters = result['characters'] as List<Character>;
      _totalPages = result['info']['pages'] as int;
      _currentPage = 1;
      _hasMore = _currentPage < _totalPages;
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadMoreCharacters() async {
    if (_isLoading || !_hasMore) return;

    _isLoading = true;
    notifyListeners();

    try {
      _currentPage++;
      final result = await _apiService.getCharacters(page: _currentPage);
      final newCharacters = result['characters'] as List<Character>;
      _characters.addAll(newCharacters);
      _hasMore = _currentPage < _totalPages;
    } catch (e) {
      _currentPage--;
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> toggleFavorite(Character character) async {
    if (_favoriteIds.contains(character.id)) {
      await _favoritesService.removeFavorite(character.id);
      _favoriteIds.remove(character.id);
    } else {
      await _favoritesService.addFavorite(character);
      _favoriteIds.add(character.id);
    }
    notifyListeners();
  }

  bool isFavorite(int characterId) {
    return _favoriteIds.contains(characterId);
  }

  Future<void> refreshFavorites() async {
    _favoriteIds = await _favoritesService.getFavoriteIds();
    notifyListeners();
  }
}
