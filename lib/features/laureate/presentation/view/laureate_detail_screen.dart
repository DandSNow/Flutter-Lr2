import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:nobel_laureates/l10n/generated/app_localizations.dart';
import 'package:nobel_laureates/common/theme/image_sources.dart';
import 'package:nobel_laureates/features/laureate/domain/i_laureate_repository.dart';
import 'package:nobel_laureates/features/laureate/domain/laureate_model.dart';
import 'package:nobel_laureates/features/laureate/presentation/bloc/detail/laureate_detail_cubit.dart';
import 'package:nobel_laureates/features/laureate/presentation/bloc/detail/laureate_detail_state.dart';
import 'package:nobel_laureates/features/laureate/presentation/utils/laureate_presentation.dart';
import 'package:nobel_laureates/features/favorites/presentation/bloc/favorites_cubit.dart';
import 'package:nobel_laureates/features/favorites/presentation/bloc/favorites_state.dart';

class LaureateDetailScreen extends StatelessWidget {
  final String id;
  final bool embedded;
  const LaureateDetailScreen({
    super.key,
    required this.id,
    this.embedded = false,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      key: ValueKey(id),
      create: (_) =>
          LaureateDetailCubit(context.read<ILaureateRepository>())..load(id),
      child: _LaureateDetailView(embedded: embedded),
    );
  }
}

class _LaureateDetailView extends StatelessWidget {
  const _LaureateDetailView({required this.embedded});
  final bool embedded;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: !embedded,
        title: Text(l.appTitle),
      ),
      body: BlocBuilder<LaureateDetailCubit, LaureateDetailState>(
        builder: (context, state) {
          return switch (state) {
            LaureateDetailLoading() => const Center(
              child: CircularProgressIndicator(),
            ),
            LaureateDetailNotFound() => Center(child: Text(l.errorLoading)),
            LaureateDetailError() => Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(l.errorLoading),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () =>
                        context.read<LaureateDetailCubit>().retry(),
                    child: Text(l.retry),
                  ),
                ],
              ),
            ),
            LaureateDetailLoaded(
              :final laureate,
              :final related,
              :final fromCache,
            ) =>
              Column(
                children: [
                  if (fromCache) _CacheBanner(text: l.cachedDataBanner),
                  Expanded(
                    child: _DetailContent(laureate: laureate, related: related),
                  ),
                ],
              ),
          };
        },
      ),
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

class _DetailContent extends StatelessWidget {
  const _DetailContent({required this.laureate, required this.related});
  final LaureateModel laureate;
  final List<LaureateModel> related;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;

    return LayoutBuilder(
      builder: (context, constraints) {
        final isNarrow = constraints.maxWidth < 640;

        final body = SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 32,
                    backgroundColor: scheme.primaryContainer,
                    child: Icon(
                      ImageSources.categoryIcon(laureate.category),
                      size: 36,
                      color: scheme.onPrimaryContainer,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Text(
                      laureate.name,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                  ),
                  BlocBuilder<FavoritesCubit, FavoritesState>(
                    builder: (context, favState) {
                      final isFav = favState.contains(laureate.id);
                      return IconButton(
                        tooltip: l.toggleFavorite,
                        iconSize: 32,
                        icon: Icon(isFav ? Icons.star : Icons.star_border),
                        onPressed: () {
                          context.read<FavoritesCubit>().toggleFavorite(
                            laureate,
                          );
                        },
                      );
                    },
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _InfoRow(label: l.category, value: laureate.localizedCategory(l)),
              _InfoRow(label: l.year, value: '${laureate.year}'),
              _InfoRow(label: l.country, value: laureate.country),
              const SizedBox(height: 16),
              Text(l.motivation, style: Theme.of(context).textTheme.titleSmall),
              const SizedBox(height: 8),
              Text(laureate.motivation),
            ],
          ),
        );

        final relatedList = SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l.relatedLaureates,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              for (final r in related)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: CircleAvatar(
                    child: Icon(ImageSources.categoryIcon(r.category)),
                  ),
                  title: Text(r.name),
                  subtitle: Text('${r.year} • ${r.country}'),
                  onTap: () => context.push('/laureates/${r.id}'),
                ),
            ],
          ),
        );

        if (isNarrow) {
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [body, const SizedBox(height: 16), relatedList],
            ),
          );
        }

        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(flex: 2, child: body),
            const VerticalDivider(width: 1),
            Expanded(flex: 1, child: relatedList),
          ],
        );
      },
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: TextStyle(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}
