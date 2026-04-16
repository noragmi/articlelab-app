import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:articlelab1/core/errors/network_exceptions.dart';
import 'package:articlelab1/core/errors/failure.dart';
import 'package:articlelab1/features/add_article/domain/entities/add_article_entity.dart';

import 'package:articlelab1/features/add_article/data/datasources/add_article_remote_data_source.dart';
import 'package:articlelab1/features/add_article/data/models/add_article_model.dart';
import 'package:articlelab1/features/add_article/domain/repositories/add_article_repository_domain.dart';

@LazySingleton(as: AddArticleRepositoryDomain)
class AddArticleRepositoryData implements AddArticleRepositoryDomain {
  final BaseAddArticleRemoteDataSource remoteDataSource;

  AddArticleRepositoryData(this.remoteDataSource);

  @override
  Future<Result<AddArticleEntity, Failure>> getAddArticle({
    required String title,
    required String link,
  }) async {
    try {
      final response = await remoteDataSource.getAddArticle(
        title: title,
        link: link,
      );
      return Success(response.toEntity());
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }
}
