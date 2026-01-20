import 'package:get_it/get_it.dart';
import 'package:quiz_app/features/admin_dashboard/data/data_source/quiz_local_data_source.dart';
import 'package:quiz_app/features/admin_dashboard/data/repository/quiz_repository_impl.dart'
    show QuizRepositoryImpl;
import 'package:quiz_app/features/admin_dashboard/domain/repository/quiz_repository.dart';
import 'package:quiz_app/features/admin_dashboard/domain/usecase/add_quiz_usecase.dart';
import 'package:quiz_app/features/admin_dashboard/domain/usecase/delete_quiz_usecase.dart';
import 'package:quiz_app/features/admin_dashboard/domain/usecase/get_all_quizzes_usecase.dart';
import 'package:quiz_app/features/admin_dashboard/domain/usecase/update_quiz_status_usecase.dart';
import 'package:quiz_app/features/admin_dashboard/presentation/bloc/quiz_bloc.dart';
import 'package:quiz_app/features/auth/data/repository/auth_repository_imp.dart';
import 'package:quiz_app/features/auth/domain/repository/auth_repository.dart';

import '../../features/auth/data/data_source/auth_user_local_ds.dart';
import '../../features/auth/domain/usecase/log_out_usecase.dart';
import '../../features/auth/domain/usecase/login_usecase.dart';
import '../../features/auth/domain/usecase/register_usecase.dart';
import '../../features/auth/presentation/bloc/auth_bloc.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  /// Data Sources
  sl.registerLazySingleton<AuthUserLocalDs>(() => AuthUserLocalDsImp());
  sl.registerLazySingleton<QuizLocalDataSource>(() => QuizLocalDataSource());

  /// Repository
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImp(local: sl()),
  );
  sl.registerLazySingleton<QuizRepository>(() => QuizRepositoryImpl(sl()));

  /// UseCases
  sl.registerLazySingleton(() => LoginUseCase(sl()));
  sl.registerLazySingleton(() => RegisterUseCase(sl()));
  sl.registerLazySingleton(() => LogOutUseCase(sl()));

  sl.registerLazySingleton(() => AddQuizUseCase(sl()));
  sl.registerLazySingleton(() => GetAllQuizzesUseCase(sl()));
  sl.registerLazySingleton(() => DeleteQuizUseCase(sl()));
  sl.registerLazySingleton(() => UpdateQuizStatusUseCase(sl()));

  /// Bloc
  sl.registerFactory(
    () => AuthBloc(
      loginUseCase: sl<LoginUseCase>(),
      registerUseCase: sl<RegisterUseCase>(),
      logOutUseCase: sl<LogOutUseCase>(),
    ),
  );
  sl.registerFactory(
    () => QuizBloc(
      addQuizUseCase: sl(),
      getAllQuizzesUseCase: sl(),
      deleteQuizUseCase: sl(),
      updateQuizStatusUseCase: sl<UpdateQuizStatusUseCase>(),
    ),
  );
}
