import 'package:multiple_result/multiple_result.dart';
import 'package:injectable/injectable.dart';
import 'package:articlelab1/core/errors/failure.dart';
import 'package:articlelab1/features/auth/domain/entities/auth_entity.dart';
import 'package:articlelab1/features/auth/domain/repositories/auth_repository_domain.dart';

@lazySingleton
class AuthUseCase {
  final AuthRepositoryDomain _repositoryData;

  AuthUseCase(this._repositoryData);

  Future<Result<AuthEntity, Failure>> getAuth({
    required String email,
    required String password,
  }) async {
    return _repositoryData.getAuth(email: email, password: password);
  }

  Future<Result<AuthEntity, Failure>> signUp({
  required String email,
  required String password,
}) async {
  return _repositoryData.signUp(
    email: email,
    password: password,
  );
}
}

