import 'package:hive/hive.dart';
import '../models/character.dart';

class FavoritesService {
  static const String _favoritesBox = 'favorites';

  Future<Box<Character>> _openBox() async {
    return await Hive.openBox<Character>(_favoritesBox);
  }

  Future<List<Character>> getFavorites() async {
    final box = await _openBox();
    return box.values.toList();
  }

  Future<void> addFavorite(Character character) async {
    final box = await _openBox();
    await box.put(character.id, character);
  }

  Future<void> removeFavorite(int characterId) async {
    final box = await _openBox();
    await box.delete(characterId);
  }

  Future<bool> isFavorite(int characterId) async {
    final box = await _openBox();
    return box.containsKey(characterId);
  }

  Future<Set<int>> getFavoriteIds() async {
    final box = await _openBox();
    return box.keys.cast<int>().toSet();
  }
}
