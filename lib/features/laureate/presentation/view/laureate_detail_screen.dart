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

class LaureateDetailScreen extends StatelessWidget {
  final String id;
  const LaureateDetailScreen({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          LaureateDetailCubit(context.read<ILaureateRepository>())..load(id),
      child: const _LaureateDetailView(),
    );
  }
}

class _LaureateDetailView extends StatelessWidget {
  const _LaureateDetailView();

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(l.appTitle)),
      body: BlocBuilder<LaureateDetailCubit, LaureateDetailState>(
        builder: (context, state) {
          return switch (state) {
            LaureateDetailLoading() => const Center(
                child: CircularProgressIndicator(),
              ),
            LaureateDetailNotFound() => Center(child: Text(l.errorLoading)),
            LaureateDetailError(:final message) => Center(
                child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                        Text(message),
                        const SizedBox(height: 16),
                        ElevatedButton(
                            onPressed: () => context.read<LaureateDetailCubit>().retry(),
                            child: Text(l.retry),
                        ),
                    ],
                ),
            ),

            LaureateDetailLoaded(:final laureate, :final related) =>
              LayoutBuilder(
                builder: (context, constraints) {
                  final isNarrow = constraints.maxWidth < 640;

                  if (isNarrow) {
                    return SingleChildScrollView(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _DetailBody(laureate: laureate),
                          const SizedBox(height: 24),
                          _RelatedList(related: related),
                        ],
                      ),
                    );
                  }

                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 2,
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.all(16),
                          child: _DetailBody(laureate: laureate),
                        ),
                      ),
                      const VerticalDivider(width: 1),
                      Expanded(
                        flex: 1,
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.all(16),
                          child: _RelatedList(related: related),
                        ),
                      ),
                    ],
                  );
                },
              ),
          };
        },
      ),
    );
  }
}

class _DetailBody extends StatelessWidget {
  final LaureateModel laureate;
  const _DetailBody({required this.laureate});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;

    return Column(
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

class _RelatedList extends StatelessWidget {
  final List<LaureateModel> related;
  const _RelatedList({required this.related});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return Column(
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
    );
  }
}
