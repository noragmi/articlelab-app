import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:articlelab1/core/services/local_keys_service.dart';
import 'package:articlelab1/features/add_article/data/models/add_article_model.dart';
import 'package:articlelab1/core/errors/network_exceptions.dart';

abstract class BaseAddArticleRemoteDataSource {
  Future<AddArticleModel> getAddArticle({
    required String title,
    required String link,
  });
}

@LazySingleton(as: BaseAddArticleRemoteDataSource)
class AddArticleRemoteDataSource implements BaseAddArticleRemoteDataSource {
  final SupabaseClient _supabase;
  final LocalKeysService _localKeysService;

  AddArticleRemoteDataSource(this._localKeysService, this._supabase);

  @override
  Future<AddArticleModel> getAddArticle({
    required String title,
    required String link,
  }) async {
    try {
      await _supabase.from('articles').insert({
        'title': title,
        'link': link,
      });
      return AddArticleModel(
        id: 1,
        firstName: "Last Name",
        lastName: "First Name",
      );
    } catch (error) {
      throw FailureExceptions.getException(error);
    }
  }
}
