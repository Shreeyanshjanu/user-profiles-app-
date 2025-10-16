import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:profileexplorerapp/domain/repositories/user_repository_impl.dart';
import '../../data/datasources/user_remote_datasource.dart';
import '../../data/datasources/favorites_local_datasource.dart';
import '../../data/models/user_model.dart';

// Provider for remote data source
final userRemoteDataSourceProvider = Provider((ref) => UserRemoteDataSource());

// Provider for favorites data source
final favoritesDataSourceProvider = Provider((ref) => FavoritesLocalDataSource());

// Provider for user repository
final userRepositoryProvider = Provider((ref) {
  final remoteDataSource = ref.read(userRemoteDataSourceProvider);
  return UserRepositoryImpl(remoteDataSource);
});

// Provider for fetching users from API
final usersProvider = FutureProvider<List<UserModel>>((ref) async {
  final repository = ref.read(userRepositoryProvider);
  return repository.getUsers();
});

// Provider for managing favorites state
final favoritesProvider = StateNotifierProvider<FavoritesNotifier, Set<String>>((ref) {
  final dataSource = ref.read(favoritesDataSourceProvider);
  return FavoritesNotifier(dataSource);
});

// Notifier class to manage favorites state
class FavoritesNotifier extends StateNotifier<Set<String>> {
  final FavoritesLocalDataSource _dataSource;

  FavoritesNotifier(this._dataSource) : super({}) {
    _loadFavorites();
  }

  // Load favorites from local storage on initialization
  Future<void> _loadFavorites() async {
    state = await _dataSource.getFavorites();
  }

  // Toggle favorite and update state
  Future<void> toggleFavorite(String uuid) async {
    await _dataSource.toggleFavorite(uuid);
    await _loadFavorites(); // Reload to sync state
  }

  // Check if user is favorite
  bool isFavorite(String uuid) {
    return state.contains(uuid);
  }
}
