import 'package:get_it/get_it.dart';

import '../../features/auth/data/data_sources/user_local_data_source.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/domain/use_cases/get_registered_user.dart';
import '../../features/auth/domain/use_cases/register_user.dart';
import '../../features/auth/presentation/bloc/auth_bloc.dart';
import '../appdatabase/app_database.dart';

final sl = GetIt.instance;

void configureDependencies() {
  sl.registerLazySingleton<AppDatabase>(() => AppDatabase.instance);
  sl.registerLazySingleton<UserLocalDataSource>(
    () => UserLocalDataSource(sl<AppDatabase>()),
  );
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(sl<UserLocalDataSource>()),
  );
  sl.registerLazySingleton<GetRegisteredUser>(
    () => GetRegisteredUser(sl<AuthRepository>()),
  );
  sl.registerLazySingleton<RegisterUser>(
    () => RegisterUser(sl<AuthRepository>()),
  );
  sl.registerFactory<AuthBloc>(() => AuthBloc(sl<RegisterUser>()));
}
