import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:articlelab1/core/services/local_keys_service.dart';
import 'package:articlelab1/features/article_details/data/models/article_details_model.dart';
import 'package:articlelab1/core/errors/network_exceptions.dart';


abstract class BaseArticleDetailsRemoteDataSource {
  Future<ArticleDetailsModel> getArticleDetails();
}


@LazySingleton(as: BaseArticleDetailsRemoteDataSource)
class ArticleDetailsRemoteDataSource implements BaseArticleDetailsRemoteDataSource {
 
  final SupabaseClient _supabase;
  final LocalKeysService _localKeysService;
  
  

   ArticleDetailsRemoteDataSource(this._localKeysService, this._supabase);



    @override
  Future<ArticleDetailsModel> getArticleDetails() async {
    try {
      return ArticleDetailsModel(id: 1, firstName: "Last Name", lastName: "First Name");
    } catch (error) {
     throw FailureExceptions.getException(error);
    }
  }
}
