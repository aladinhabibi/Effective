import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/character.dart';
import '../providers/character_provider.dart';
import '../widgets/character_card.dart';

enum SortOption { name, status, species, episodes }

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  SortOption _currentSort = SortOption.name;
  bool _ascending = true;

  List<Character> _sortFavorites(List<Character> favorites) {
    final sorted = List<Character>.from(favorites);

    switch (_currentSort) {
      case SortOption.name:
        sorted.sort((a, b) => a.name.compareTo(b.name));
        break;
      case SortOption.status:
        sorted.sort((a, b) => a.status.compareTo(b.status));
        break;
      case SortOption.species:
        sorted.sort((a, b) => a.species.compareTo(b.species));
        break;
      case SortOption.episodes:
        sorted.sort((a, b) => a.episodeCount.compareTo(b.episodeCount));
        break;
    }

    return _ascending ? sorted : sorted.reversed.toList();
  }

  String _getSortLabel(SortOption option) {
    switch (option) {
      case SortOption.name:
        return 'Name';
      case SortOption.status:
        return 'Status';
      case SortOption.species:
        return 'Species';
      case SortOption.episodes:
        return 'Episodes';
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorites'),
        actions: [
          PopupMenuButton<SortOption>(
            icon: const Icon(Icons.sort),
            tooltip: 'Sort by',
            onSelected: (option) {
              setState(() {
                if (_currentSort == option) {
                  _ascending = !_ascending;
                } else {
                  _currentSort = option;
                  _ascending = true;
                }
              });
            },
            itemBuilder: (context) => SortOption.values.map((option) {
              final isSelected = _currentSort == option;
              return PopupMenuItem(
                value: option,
                child: Row(
                  children: [
                    if (isSelected)
                      Icon(
                        _ascending ? Icons.arrow_upward : Icons.arrow_downward,
                        size: 18,
                        color: theme.colorScheme.primary,
                      )
                    else
                      const SizedBox(width: 18),
                    const SizedBox(width: 8),
                    Text(
                      _getSortLabel(option),
                      style: TextStyle(
                        fontWeight: isSelected
                            ? FontWeight.bold
                            : FontWeight.normal,
                        color: isSelected ? theme.colorScheme.primary : null,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ],
      ),
      body: Consumer<CharacterProvider>(
        builder: (context, provider, _) {
          final favorites = _sortFavorites(provider.favorites);

          if (favorites.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.star_border,
                    size: 80,
                    color: theme.colorScheme.outline,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No favorites yet',
                    style: theme.textTheme.titleLarge?.copyWith(
                      color: theme.colorScheme.outline,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Add characters to your favorites\nby tapping the star icon',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.outline,
                    ),
                  ),
                ],
              ),
            );
          }

          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.65,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemCount: favorites.length,
            itemBuilder: (context, index) {
              final character = favorites[index];
              return AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: CharacterCard(
                  key: ValueKey(character.id),
                  character: character,
                  isFavorite: true,
                  onFavoriteToggle: () => provider.toggleFavorite(character),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
