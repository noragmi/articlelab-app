import 'package:multiple_result/multiple_result.dart';
import 'package:articlelab1/core/errors/failure.dart';
import 'package:articlelab1/features/auth/domain/entities/auth_entity.dart';

abstract class AuthRepositoryDomain {
  Future<Result<AuthEntity, Failure>> getAuth({
    required String email,
    required String password,
  });

  Future<Result<AuthEntity, Failure>> signUp({
    required String email,
    required String password,
  });
}
