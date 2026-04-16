import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:articlelab1/core/services/local_keys_service.dart';
import 'package:articlelab1/features/home/data/models/home_model.dart';
import 'package:articlelab1/core/errors/network_exceptions.dart';

abstract class BaseHomeRemoteDataSource {
  Future<List<HomeModel>> getHome();
}

@LazySingleton(as: BaseHomeRemoteDataSource)
class HomeRemoteDataSource implements BaseHomeRemoteDataSource {
  final SupabaseClient _supabase;
  final LocalKeysService _localKeysService;

  HomeRemoteDataSource(this._localKeysService, this._supabase);

  @override
  Future<List<HomeModel>> getHome() async {
    try {
      final response = await _supabase.from('articles').select();

      return response
          .map<HomeModel>((json) => HomeModel.fromJson(json))
          .toList();
    } catch (error) {
      throw FailureExceptions.getException(error);
    }
  }
}
