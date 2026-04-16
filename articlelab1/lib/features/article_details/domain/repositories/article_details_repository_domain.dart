import 'package:multiple_result/multiple_result.dart';
import 'package:articlelab1/core/errors/failure.dart';
import 'package:articlelab1/features/article_details/domain/entities/article_details_entity.dart';

abstract class ArticleDetailsRepositoryDomain {
    Future<Result<ArticleDetailsEntity, Failure>> getArticleDetails();
}
