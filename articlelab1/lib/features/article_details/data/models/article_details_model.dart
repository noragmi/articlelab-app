import 'package:articlelab1/features/article_details/domain/entities/article_details_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'article_details_model.freezed.dart';
part 'article_details_model.g.dart';

@freezed
abstract class ArticleDetailsModel with _$ArticleDetailsModel {
  const factory ArticleDetailsModel({
    required int id,
    required String firstName,
    required String lastName,
    
  }) = _ArticleDetailsModel;

  factory ArticleDetailsModel.fromJson(Map<String, Object?> json) => _$ArticleDetailsModelFromJson(json);
}



extension ArticleDetailsModelMapper on ArticleDetailsModel {
  ArticleDetailsEntity toEntity() {
    return ArticleDetailsEntity(id: id, firstName: firstName, lastName: lastName);
  }
  }
