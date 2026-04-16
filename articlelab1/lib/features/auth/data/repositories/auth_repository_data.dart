import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:articlelab1/core/errors/network_exceptions.dart';
import 'package:articlelab1/core/errors/failure.dart';
import 'package:articlelab1/features/auth/domain/entities/auth_entity.dart';

import 'package:articlelab1/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:articlelab1/features/auth/data/models/auth_model.dart';
import 'package:articlelab1/features/auth/domain/repositories/auth_repository_domain.dart';

@LazySingleton(as: AuthRepositoryDomain)
class AuthRepositoryData implements AuthRepositoryDomain {
  final BaseAuthRemoteDataSource remoteDataSource;

  AuthRepositoryData(this.remoteDataSource);

  @override
  Future<Result<AuthEntity, Failure>> getAuth({
    required String email,
    required String password,
  }) async {
    try {
      final response = await remoteDataSource.getAuth(
        email: email,
        password: password,
      );
      return Success(response.toEntity());
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }

  @override
  Future<Result<AuthEntity, Failure>> signUp({
    required String email,
    required String password,
  }) async {
    try {
      final response = await remoteDataSource.signUp(
        email: email,
        password: password,
      );

      return Success(response.toEntity());
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }
}
