import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:articlelab1/core/services/local_keys_service.dart';
import 'package:articlelab1/features/auth/data/models/auth_model.dart';
import 'package:articlelab1/core/errors/network_exceptions.dart';

abstract class BaseAuthRemoteDataSource {
  Future<AuthModel> getAuth({required String email, required String password});
  Future<AuthModel> signUp({required String email, required String password});
}

@LazySingleton(as: BaseAuthRemoteDataSource)
class AuthRemoteDataSource implements BaseAuthRemoteDataSource {
  final SupabaseClient _supabase;
  final LocalKeysService _localKeysService;

  AuthRemoteDataSource(this._localKeysService, this._supabase);

  @override
  Future<AuthModel> getAuth({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _supabase.auth.signInWithPassword(
        email: email,

        password: password,
      );
      final user = response.user;
      return AuthModel(
        id: 1,
        firstName: user?.email ?? "",
        lastName: user?.email ?? "",
      );
    } catch (error) {
      throw FailureExceptions.getException(error);
    }
  }

  @override
  Future<AuthModel> signUp({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _supabase.auth.signUp(
        email: email,
        password: password,
      );

      final user = response.user;

      return AuthModel(
        id: 1,
        firstName: user?.email ?? "",
        lastName: user?.email ?? "",
      );
    } catch (error) {
      throw FailureExceptions.getException(error);
    }
  }
}
