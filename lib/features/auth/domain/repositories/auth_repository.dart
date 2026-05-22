import 'package:di_splitaja/features/auth/domain/entities/login_entity.dart';
import 'package:di_splitaja/features/auth/domain/entities/register_entity.dart';

abstract class AuthRepository {
  Future<void> register(RegisterEntity data);
  Future<void> login(LoginEntity data);
}
