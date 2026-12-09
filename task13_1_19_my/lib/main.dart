import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task13_1_19_my/common/app_colors.dart';
import 'package:task13_1_19_my/feature/presentation/bloc/person_list_cubit/person_list_cubit.dart';
import 'package:task13_1_19_my/feature/presentation/bloc/search_bloc/search_bloc.dart';
import 'package:task13_1_19_my/locator_service.dart' as di;
  
import 'feature/presentation/pages/person_screen.dart';
import 'locator_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<PersonListCubit>(
            create: (context) => sl<PersonListCubit>()..loadPerson()),
        BlocProvider<PersonSearchBloc>(
            create: (context) => sl<PersonSearchBloc>()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          scaffoldBackgroundColor: AppColors.mainBackground,
          colorScheme: ColorScheme.fromSeed(
            seedColor: AppColors.accent,
            brightness: Brightness.light,
            surface: AppColors.cellBackground,
          ),
          appBarTheme: const AppBarTheme(
            backgroundColor: AppColors.mainBackground,
            foregroundColor: AppColors.textColor,
            centerTitle: true,
            elevation: 0,
            titleTextStyle: TextStyle(
              color: AppColors.textColor,
              fontSize: 19,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.3,
            ),
          ),
          textTheme: const TextTheme(
            bodyMedium: TextStyle(color: AppColors.textColor),
            bodyLarge: TextStyle(color: AppColors.textColor),
          ),
          dividerColor: AppColors.divider,
          progressIndicatorTheme: const ProgressIndicatorThemeData(
            color: AppColors.accent,
          ),
        ),
        home: HomePage(),
      ),
    );
  }
}