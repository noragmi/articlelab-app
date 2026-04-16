import 'package:multiple_result/multiple_result.dart';
import 'package:injectable/injectable.dart';
import 'package:articlelab1/core/errors/failure.dart';
import 'package:articlelab1/features/article_details/domain/entities/article_details_entity.dart';
import 'package:articlelab1/features/article_details/domain/repositories/article_details_repository_domain.dart';


@lazySingleton
class ArticleDetailsUseCase {
  final ArticleDetailsRepositoryDomain _repositoryData;

  ArticleDetailsUseCase(this._repositoryData);

   Future<Result<ArticleDetailsEntity, Failure>> getArticleDetails() async {
    return _repositoryData.getArticleDetails();
  }
}
