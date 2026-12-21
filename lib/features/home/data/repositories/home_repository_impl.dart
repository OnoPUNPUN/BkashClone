import '../../../auth/domain/repositories/auth_repository.dart';
import '../../domain/entities/home_feed.dart';
import '../../domain/repositories/home_repository.dart';
import '../data_sources/home_local_data_source.dart';

class HomeRepositoryImpl implements HomeRepository {
  const HomeRepositoryImpl(this._localDataSource, this._authRepository);

  final HomeLocalDataSource _localDataSource;
  final AuthRepository _authRepository;

  @override
  Future<HomeFeed> getHomeFeed() async {
    final user = await _authRepository.getRegisteredUser();
    return _localDataSource.fetchHomeFeed(
      userName: user?.name ?? '',
      balance: user?.balance ?? 10000.0,
    );
  }
}
