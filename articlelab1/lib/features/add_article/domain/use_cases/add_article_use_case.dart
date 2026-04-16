import 'package:multiple_result/multiple_result.dart';
import 'package:injectable/injectable.dart';
import 'package:articlelab1/core/errors/failure.dart';
import 'package:articlelab1/features/add_article/domain/entities/add_article_entity.dart';
import 'package:articlelab1/features/add_article/domain/repositories/add_article_repository_domain.dart';

@lazySingleton
class AddArticleUseCase {
  final AddArticleRepositoryDomain _repositoryData;

  AddArticleUseCase(this._repositoryData);

  Future<Result<AddArticleEntity, Failure>> getAddArticle({
    required String title,
    required String link,
  }) async {
    return _repositoryData.getAddArticle(title: title, link: link);
  }
}
