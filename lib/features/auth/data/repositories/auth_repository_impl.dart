import 'package:di_splitaja/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:di_splitaja/features/auth/domain/entities/login_entity.dart';
import 'package:di_splitaja/features/auth/domain/entities/register_entity.dart';
import 'package:di_splitaja/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remote;

  AuthRepositoryImpl([AuthRemoteDataSource? remote])
    : remote = remote ?? AuthRemoteDataSource();

  @override
  Future<void> login(LoginEntity data) async {
    await remote.login(data.emailOrPhone, data.password);
  }

  @override
  Future<void> register(RegisterEntity data) {
    return remote.register(data.name, data.email, data.phone, data.password);
  }
}
