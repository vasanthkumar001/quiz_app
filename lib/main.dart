import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:quiz_app/core/theme/app_theme.dart';
import 'package:quiz_app/features/admin_dashboard/presentation/bloc/quiz_bloc.dart';
import 'package:quiz_app/features/auth/presentation/bloc/auth_bloc.dart';

import 'core/di/injection.dart';
import 'features/auth/presentation/view/app_entry_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return MultiBlocProvider(
          providers: [
            BlocProvider<AuthBloc>(create: (_) => sl<AuthBloc>()),
            BlocProvider<QuizBloc>(create: (_) => sl<QuizBloc>()),
          ],
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Quiz App',
            theme: AppTheme.themeData,
            home: const AppEntryPage(),
          ),
        );
      },
    );
  }
}
