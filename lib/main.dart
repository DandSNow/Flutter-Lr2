import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'app.dart';
import 'features/laureate/data/laureate_repository.dart';
import 'features/laureate/domain/i_laureate_repository.dart';
import 'features/laureate/presentation/bloc/list/laureate_list_cubit.dart';
import 'features/settings/presentation/app_settings_cubit.dart';

void main() {
  // Включает обновление URL в адресной строке браузера при навигации
  GoRouter.optionURLReflectsImperativeAPIs = true;

  runApp(
    MultiRepositoryProvider(
      providers: [
        RepositoryProvider<ILaureateRepository>(
          create: (_) => LaureateRepository(),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => AppSettingsCubit()),
          BlocProvider(
            create: (ctx) => LaureateListCubit(ctx.read<ILaureateRepository>()),
          ),
        ],
        child: const App(),
      ),
    ),
  );
}
