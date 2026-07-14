import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'core/theme/app_theme.dart';
import 'features/farms/data/datasources/farm_local_datasource.dart';
import 'features/farms/data/repositories/farm_repository_impl.dart';
import 'features/farms/presentation/cubit/farms_cubit.dart';
import 'features/home/home_shell.dart';
import 'features/plots/data/datasources/plot_local_datasource.dart';
import 'features/plots/data/repositories/plot_repository_impl.dart';
import 'features/plots/presentation/cubit/plots_cubit.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: '.env'); // needs OPENWEATHER_API_KEY set
  runApp(const FarmSetuApp());
}

class FarmSetuApp extends StatelessWidget {
  const FarmSetuApp({super.key});

  @override
  Widget build(BuildContext context) {
    // providing these app-wide so list/map tabs share one cubit each
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => FarmsCubit(
            FarmRepositoryImpl(FarmLocalDataSourceImpl()),
          ),
        ),
        BlocProvider(
          create: (_) => PlotsCubit(
            PlotRepositoryImpl(PlotLocalDataSourceImpl()),
          ),
        ),
      ],
      child: MaterialApp(
        title: 'FarmSetu Assignment',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        home: const HomeShell(),
      ),
    );
  }
}
