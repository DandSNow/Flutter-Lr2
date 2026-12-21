import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nobel_laureates/l10n/generated/app_localizations.dart';
import 'package:nobel_laureates/features/settings/presentation/app_settings_cubit.dart';
import 'package:nobel_laureates/features/laureate/presentation/bloc/list/laureate_list_cubit.dart';
import 'package:nobel_laureates/features/laureate/presentation/bloc/list/laureate_list_state.dart';

import 'widgets/laureate_card.dart';

class LaureateListScreen extends StatefulWidget {
  const LaureateListScreen({super.key});
  @override
  State<LaureateListScreen> createState() => _LaureateListScreenState();
}

class _LaureateListScreenState extends State<LaureateListScreen> {
  late final TextEditingController _controller;
  late final LaureateListCubit _cubit;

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

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(l.appTitle),
        actions: [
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
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: _controller,
              decoration: InputDecoration(
                hintText: l.searchHint,
                prefixIcon: const Icon(Icons.search),
                border: const OutlineInputBorder(),
              ),
              onChanged: (q) => context.read<LaureateListCubit>().search(q),
            ),
          ),
          Expanded(
            child: BlocBuilder<LaureateListCubit, LaureateListState>(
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
                            onPressed: () =>
                                context.read<LaureateListCubit>().load(),
                            child: Text(l.retry),
                          ),
                        ],
                      ),
                    ),
                  LaureateListNotFound() => Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(l.nothingFound),
                          const SizedBox(height: 8),
                          Text(l.tryAnotherQuery),
                        ],
                      ),
                    ),
                  LaureateListLoaded(:final laureates) => ListView.builder(
                      itemCount: laureates.length,
                      itemBuilder: (_, i) =>
                          LaureateCard(laureate: laureates[i]),
                    ),
                };
              },
            ),
          ),
        ],
      ),
    );
  }
}
