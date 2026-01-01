import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:hive/hive.dart';
import '../models/character.dart';

class ApiService {
  static const String _baseUrl = 'https://rickandmortyapi.com/api';
  static const String _charactersBox = 'characters_cache';
  static const String _pageInfoBox = 'page_info';

  Future<Map<String, dynamic>> getCharacters({int page = 1}) async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/character?page=$page'),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final List<dynamic> results = data['results'];
        final characters = results
            .map((json) => Character.fromJson(json))
            .toList();

        // Cache the data
        await _cacheCharacters(characters, page);
        await _cachePageInfo(data['info']);

        return {'characters': characters, 'info': data['info']};
      } else {
        throw Exception('Failed to load characters');
      }
    } catch (e) {
      // Try to load from cache if offline
      final cachedData = await _getCachedCharacters(page);
      if (cachedData != null) {
        return cachedData;
      }
      rethrow;
    }
  }

  Future<void> _cacheCharacters(List<Character> characters, int page) async {
    final box = await Hive.openBox<List>(_charactersBox);
    final characterMaps = characters.map((c) => c.toJson()).toList();
    await box.put('page_$page', characterMaps);
  }

  Future<void> _cachePageInfo(Map<String, dynamic> info) async {
    final box = await Hive.openBox(_pageInfoBox);
    await box.put('info', info);
  }

  Future<Map<String, dynamic>?> _getCachedCharacters(int page) async {
    try {
      final charactersBox = await Hive.openBox<List>(_charactersBox);
      final pageInfoBox = await Hive.openBox(_pageInfoBox);

      final cachedList = charactersBox.get('page_$page');
      final cachedInfo = pageInfoBox.get('info');

      if (cachedList != null) {
        final characters = cachedList
            .map((json) => Character.fromJson(Map<String, dynamic>.from(json)))
            .toList();

        return {
          'characters': characters,
          'info': cachedInfo ?? {'pages': 1, 'count': characters.length},
        };
      }
    } catch (e) {
      return null;
    }
    return null;
  }
}
