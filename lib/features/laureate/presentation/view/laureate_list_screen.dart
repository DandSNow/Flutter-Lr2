import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:nobel_laureates/l10n/generated/app_localizations.dart';
import 'package:nobel_laureates/features/settings/presentation/app_settings_cubit.dart';
import 'package:nobel_laureates/features/laureate/presentation/bloc/list/laureate_list_cubit.dart';
import 'package:nobel_laureates/features/laureate/presentation/bloc/list/laureate_list_state.dart';
import 'package:nobel_laureates/features/favorites/presentation/bloc/favorites_cubit.dart';
import 'package:nobel_laureates/features/favorites/presentation/bloc/favorites_state.dart';
import 'package:nobel_laureates/features/favorites/utils/favorites_exporter.dart';

import 'laureate_detail_screen.dart';
import 'widgets/laureate_card.dart';

class LaureateListScreen extends StatefulWidget {
  const LaureateListScreen({super.key});

  @override
  State<LaureateListScreen> createState() => _LaureateListScreenState();
}

class _LaureateListScreenState extends State<LaureateListScreen> {
  late final TextEditingController _controller;
  late final LaureateListCubit _cubit;
  bool _showFavorites = false;
  String? _selectedId;

  @override
  void initState() {
    super.initState();
    _cubit = context.read<LaureateListCubit>();
    _controller = TextEditingController(text: _initialQuery());
  }

  String _initialQuery() {
    final s = _cubit.state;
    if (s is LaureateListLoaded) return s.query;
    if (s is LaureateListNotFound) return s.query;
    return '';
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _exportFavorites(BuildContext context) async {
    final l = AppLocalizations.of(context)!;
    final favState = context.read<FavoritesCubit>().state;
    final result = await exportFavoritesFile(favState.items);
    if (!context.mounted) return;

    final String message;
    if (result.startsWith('ERROR:')) {
      message = '${l.favoritesExportError}: ${result.substring(6)}';
    } else if (result.contains('\\') || result.contains('/')) {
      message = l.favoritesExportedPath(result);
    } else {
      message = l.favoritesExportedWeb(result);
    }

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final width = MediaQuery.sizeOf(context).width;
    final isWide = width >= 840;

    return Scaffold(
      appBar: AppBar(
        title: Text(l.appTitle),
        actions: [
          IconButton(
            tooltip: l.exportFavorites,
            icon: const Icon(Icons.download),
            onPressed: () => _exportFavorites(context),
          ),
          IconButton(
            tooltip: l.toggleTheme,
            icon: const Icon(Icons.brightness_6),
            onPressed: () => context.read<AppSettingsCubit>().toggleTheme(),
          ),
          IconButton(
            tooltip: l.toggleLanguage,
            icon: const Icon(Icons.translate),
            onPressed: () => context.read<AppSettingsCubit>().toggleLocale(),
          ),
        ],
      ),
      body: Row(
        children: [
          Expanded(
            flex: isWide ? 2 : 1,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: SegmentedButton<bool>(
                    segments: [
                      ButtonSegment(value: false, label: Text(l.allTab)),
                      ButtonSegment(value: true, label: Text(l.favoritesTab)),
                    ],
                    selected: {_showFavorites},
                    onSelectionChanged: (s) {
                      setState(() => _showFavorites = s.first);
                    },
                  ),
                ),
                if (!_showFavorites)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: TextField(
                      controller: _controller,
                      decoration: InputDecoration(
                        hintText: l.searchHint,
                        prefixIcon: const Icon(Icons.search),
                        border: const OutlineInputBorder(),
                      ),
                      onChanged: (q) =>
                          context.read<LaureateListCubit>().search(q),
                    ),
                  ),
                const SizedBox(height: 8),
                Expanded(
                  child: _showFavorites
                      ? _buildFavoritesList(context, l, isWide)
                      : _buildAllList(context, l, isWide),
                ),
              ],
            ),
          ),
          if (isWide) ...[
            const VerticalDivider(width: 1),
            Expanded(
              flex: 3,
              child: _selectedId == null
                  ? Center(child: Text(l.selectLaureateHint))
                  : LaureateDetailScreen(
                      key: ValueKey(_selectedId),
                      id: _selectedId!,
                      embedded: true,
                    ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildFavoritesList(
    BuildContext context,
    AppLocalizations l,
    bool isWide,
  ) {
    return BlocBuilder<FavoritesCubit, FavoritesState>(
      builder: (context, favState) {
        if (favState.items.isEmpty) {
          return Center(child: Text(l.favoritesEmpty));
        }
        return ListView.builder(
          itemCount: favState.items.length,
          itemBuilder: (_, i) {
            final item = favState.items[i];
            return LaureateCard(
              laureate: item,
              selected: isWide && _selectedId == item.id,
              onTap: () {
                if (isWide) {
                  setState(() => _selectedId = item.id);
                } else {
                  context.push('/laureates/${item.id}');
                }
              },
            );
          },
        );
      },
    );
  }

  Widget _buildAllList(BuildContext context, AppLocalizations l, bool isWide) {
    return BlocBuilder<LaureateListCubit, LaureateListState>(
      builder: (context, state) {
        return switch (state) {
          LaureateListLoading() => const Center(
            child: CircularProgressIndicator(),
          ),
          LaureateListError() => Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(l.errorLoading),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () => context.read<LaureateListCubit>().load(),
                  child: Text(l.retry),
                ),
              ],
            ),
          ),
          LaureateListNotFound(:final fromCache) => Column(
            children: [
              if (fromCache) _CacheBanner(text: l.cachedDataBanner),
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(l.nothingFound),
                      const SizedBox(height: 8),
                      Text(l.tryAnotherQuery),
                    ],
                  ),
                ),
              ),
            ],
          ),
          LaureateListLoaded(:final laureates, :final fromCache) => Column(
            children: [
              if (fromCache) _CacheBanner(text: l.cachedDataBanner),
              Expanded(
                child: ListView.builder(
                  itemCount: laureates.length,
                  itemBuilder: (_, i) {
                    final item = laureates[i];
                    return LaureateCard(
                      laureate: item,
                      selected: isWide && _selectedId == item.id,
                      onTap: () {
                        if (isWide) {
                          setState(() => _selectedId = item.id);
                        } else {
                          context.push('/laureates/${item.id}');
                        }
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        };
      },
    );
  }
}

class _CacheBanner extends StatelessWidget {
  const _CacheBanner({required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      width: double.infinity,
      color: cs.tertiaryContainer,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Text(text, style: TextStyle(color: cs.onTertiaryContainer)),
    );
  }
}
