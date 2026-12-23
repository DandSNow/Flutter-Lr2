import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'common/network/dio_client.dart';
import 'features/laureate/data/api/laureate_api.dart';
import 'features/laureate/data/data_sources/network_laureate_data_source.dart';
import 'features/laureate/data/data_sources/shared_preferences_laureate_local_data_source.dart';
import 'features/laureate/data/laureate_repository.dart';
import 'features/laureate/domain/i_laureate_repository.dart';
import 'features/laureate/presentation/bloc/list/laureate_list_cubit.dart';
import 'features/favorites/presentation/bloc/favorites_cubit.dart';
import 'features/settings/data/app_preferences.dart';
import 'features/settings/presentation/app_settings_cubit.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  GoRouter.optionURLReflectsImperativeAPIs = true;

  final appPreferences = await AppPreferences.create();
  final sharedPreferencesAsync = SharedPreferencesAsync();

  final dio = createDioClient();
  final api = LaureateApi(dio);
  final remoteDataSource = NetworkLaureateDataSource(api);
  final localDataSource = SharedPreferencesLaureateLocalDataSource(
    sharedPreferencesAsync,
  );
  final repository = LaureateRepository(remoteDataSource, localDataSource);

  runApp(
    MultiRepositoryProvider(
      providers: [
        RepositoryProvider<ILaureateRepository>.value(value: repository),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => AppSettingsCubit(appPreferences)),
          BlocProvider(create: (_) => FavoritesCubit(localDataSource)),
          BlocProvider(
            create: (ctx) => LaureateListCubit(ctx.read<ILaureateRepository>()),
          ),
        ],
        child: const App(),
      ),
    ),
  );
}
