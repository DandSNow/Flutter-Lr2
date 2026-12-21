import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'app.dart';
import 'common/network/dio_client.dart';
import 'features/laureate/data/api/laureate_api.dart';
import 'features/laureate/data/data_sources/network_laureate_data_source.dart';
import 'features/laureate/data/laureate_repository.dart';
import 'features/laureate/domain/i_laureate_repository.dart';
import 'features/laureate/presentation/bloc/list/laureate_list_cubit.dart';
import 'features/settings/presentation/app_settings_cubit.dart';

void main() {
  GoRouter.optionURLReflectsImperativeAPIs = true;

  final dio = createDioClient();
  final api = LaureateApi(dio);
  final dataSource = NetworkLaureateDataSource(api);
  final repository = LaureateRepository(dataSource);

  runApp(
    MultiRepositoryProvider(
      providers: [
        RepositoryProvider<ILaureateRepository>.value(value: repository),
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
