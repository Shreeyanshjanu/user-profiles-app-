import 'package:profileexplorerapp/data/datasources/user_remote_datasource.dart';
import 'package:profileexplorerapp/data/models/user_model.dart';

import '../../domain/repositories/user_repository.dart';


// Implementation of UserRepository
class UserRepositoryImpl implements UserRepository {
  final UserRemoteDataSource remoteDataSource;

  UserRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<UserModel>> getUsers() async {
    return await remoteDataSource.fetchUsers();
  }
}
