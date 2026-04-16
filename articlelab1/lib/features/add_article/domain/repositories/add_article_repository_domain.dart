import 'package:multiple_result/multiple_result.dart';
import 'package:articlelab1/core/errors/failure.dart';
import 'package:articlelab1/features/add_article/domain/entities/add_article_entity.dart';

abstract class AddArticleRepositoryDomain {
  Future<Result<AddArticleEntity, Failure>> getAddArticle({
    required String title,
    required String link,
  });
}
