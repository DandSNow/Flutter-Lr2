import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:nobel_laureates/l10n/generated/app_localizations.dart';
import 'package:nobel_laureates/common/theme/image_sources.dart';

import '../../../domain/laureate_model.dart';
import '../../utils/laureate_presentation.dart';
import '../../../../favorites/presentation/bloc/favorites_cubit.dart';
import '../../../../favorites/presentation/bloc/favorites_state.dart';

class LaureateCard extends StatelessWidget {
  const LaureateCard({
    super.key,
    required this.laureate,
    this.onTap,
    this.selected = false,
  });

  final LaureateModel laureate;
  final VoidCallback? onTap;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final cs = Theme.of(context).colorScheme;

    return BlocBuilder<FavoritesCubit, FavoritesState>(
      builder: (context, favState) {
        final isFav = favState.contains(laureate.id);
        return Card(
          color: selected ? cs.secondaryContainer : null,
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: ListTile(
            onTap: onTap ?? () => context.push('/laureates/${laureate.id}'),
            leading: CircleAvatar(
              backgroundColor: cs.primaryContainer,
              child: Icon(
                ImageSources.categoryIcon(laureate.category),
                color: cs.onPrimaryContainer,
              ),
            ),
            title: Text(laureate.name),
            subtitle: Text(
              '${laureate.localizedCategory(l)} • ${laureate.year}',
            ),
            trailing: IconButton(
              tooltip: l.toggleFavorite,
              icon: Icon(isFav ? Icons.star : Icons.star_border),
              onPressed: () {
                context.read<FavoritesCubit>().toggleFavorite(laureate);
              },
            ),
          ),
        );
      },
    );
  }
}
