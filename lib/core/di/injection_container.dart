import 'package:get_it/get_it.dart';

import '../../features/auth/data/data_sources/user_local_data_source.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/domain/use_cases/get_registered_user.dart';
import '../../features/auth/domain/use_cases/register_user.dart';
import '../../features/auth/domain/use_cases/verify_user_pin.dart';
import '../../features/auth/presentation/bloc/auth_bloc.dart';
import '../../features/home/data/data_sources/home_local_data_source.dart';
import '../../features/home/data/repositories/home_repository_impl.dart';
import '../../features/home/domain/repositories/home_repository.dart';
import '../../features/home/domain/use_cases/get_home_feed.dart';
import '../../features/home/presentation/bloc/home_bloc.dart';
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
  sl.registerLazySingleton<VerifyUserPin>(
    () => VerifyUserPin(sl<AuthRepository>()),
  );
  sl.registerFactory<AuthBloc>(
    () => AuthBloc(sl<RegisterUser>(), sl<VerifyUserPin>()),
  );

  sl.registerLazySingleton<HomeLocalDataSource>(
    () => const HomeLocalDataSourceImpl(),
  );
  sl.registerLazySingleton<HomeRepository>(
    () => HomeRepositoryImpl(sl<HomeLocalDataSource>(), sl<AuthRepository>()),
  );
  sl.registerLazySingleton<GetHomeFeed>(
    () => GetHomeFeed(sl<HomeRepository>()),
  );
  sl.registerFactory<HomeBloc>(() => HomeBloc(sl<GetHomeFeed>()));
}
