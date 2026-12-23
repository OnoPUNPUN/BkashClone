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
import '../../features/inbox/data/data_sources/transaction_local_data_source.dart';
import '../../features/inbox/data/repositories/transaction_repository_impl.dart';
import '../../features/inbox/domain/repositories/transaction_repository.dart';
import '../../features/inbox/domain/use_cases/get_transactions.dart';
import '../../features/inbox/presentation/bloc/inbox_bloc.dart';
import '../../features/send_money/data/data_sources/send_money_local_data_source.dart';
import '../../features/send_money/data/repositories/send_money_repository_impl.dart';
import '../../features/send_money/domain/repositories/send_money_repository.dart';
import '../../features/send_money/domain/use_cases/execute_send_money.dart';
import '../../features/send_money/domain/use_cases/get_send_money_contacts.dart';
import '../../features/send_money/presentation/bloc/send_money_bloc.dart';
import '../appdatabase/app_database.dart';
import '../appdatabase/transaction_database.dart';
import '../network/internet_checker.dart';

final sl = GetIt.instance;

void configureDependencies() {
  sl.registerLazySingleton<InternetChecker>(() => const InternetChecker());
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

  sl.registerLazySingleton<TransactionDatabase>(
    () => TransactionDatabase.instance,
  );
  sl.registerLazySingleton<TransactionLocalDataSource>(
    () => TransactionLocalDataSourceImpl(sl<TransactionDatabase>()),
  );
  sl.registerLazySingleton<TransactionRepository>(
    () => TransactionRepositoryImpl(sl<TransactionLocalDataSource>()),
  );
  sl.registerLazySingleton<GetTransactions>(
    () => GetTransactions(sl<TransactionRepository>()),
  );
  sl.registerFactory<InboxBloc>(() => InboxBloc(sl<GetTransactions>()));

  sl.registerLazySingleton<SendMoneyLocalDataSource>(
    () => const SendMoneyLocalDataSourceImpl(),
  );
  sl.registerLazySingleton<SendMoneyRepository>(
    () => SendMoneyRepositoryImpl(
      sl<SendMoneyLocalDataSource>(),
      sl<UserLocalDataSource>(),
      sl<TransactionRepository>(),
    ),
  );
  sl.registerLazySingleton<GetSendMoneyContacts>(
    () => GetSendMoneyContacts(sl<SendMoneyRepository>()),
  );
  sl.registerLazySingleton<ExecuteSendMoney>(
    () => ExecuteSendMoney(sl<SendMoneyRepository>()),
  );
  sl.registerFactory<SendMoneyBloc>(
    () => SendMoneyBloc(
      sl<GetSendMoneyContacts>(),
      sl<ExecuteSendMoney>(),
      sl<SendMoneyRepository>(),
    ),
  );
}
