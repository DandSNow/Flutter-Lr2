import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:nobel_laureates/l10n/generated/app_localizations.dart';
import 'package:nobel_laureates/common/theme/image_sources.dart';
import 'package:nobel_laureates/features/laureate/domain/laureate_model.dart';
import 'package:nobel_laureates/features/laureate/presentation/utils/laureate_presentation.dart';

class LaureateCard extends StatelessWidget {
  final LaureateModel laureate;
  const LaureateCard({super.key, required this.laureate});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: scheme.primaryContainer,
          child: Icon(
            ImageSources.categoryIcon(laureate.category),
            color: scheme.onPrimaryContainer,
          ),
        ),
        title: Text(laureate.name),
        subtitle: Text('${laureate.localizedCategory(l)} • ${laureate.year}'),
        onTap: () => context.push('/laureates/${laureate.id}'),
      ),
    );
  }
}
