
import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:articlelab1/core/errors/network_exceptions.dart';
import 'package:articlelab1/core/errors/failure.dart';
import 'package:articlelab1/features/article_details/domain/entities/article_details_entity.dart';

import 'package:articlelab1/features/article_details/data/datasources/article_details_remote_data_source.dart';
import 'package:articlelab1/features/article_details/data/models/article_details_model.dart';
import 'package:articlelab1/features/article_details/domain/repositories/article_details_repository_domain.dart';

@LazySingleton(as: ArticleDetailsRepositoryDomain)
class ArticleDetailsRepositoryData implements ArticleDetailsRepositoryDomain{
  final BaseArticleDetailsRemoteDataSource remoteDataSource;


  ArticleDetailsRepositoryData(this.remoteDataSource);

@override
  Future<Result<ArticleDetailsEntity, Failure>> getArticleDetails() async {
    try {
      final response = await remoteDataSource.getArticleDetails();
      return Success(response.toEntity());
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }
}
