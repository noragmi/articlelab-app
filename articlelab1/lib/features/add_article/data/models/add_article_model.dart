import 'package:articlelab1/features/add_article/domain/entities/add_article_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'add_article_model.freezed.dart';
part 'add_article_model.g.dart';

@freezed
abstract class AddArticleModel with _$AddArticleModel {
  const factory AddArticleModel({
    required int id,
    required String firstName,
    required String lastName,
    
  }) = _AddArticleModel;

  factory AddArticleModel.fromJson(Map<String, Object?> json) => _$AddArticleModelFromJson(json);
}



extension AddArticleModelMapper on AddArticleModel {
  AddArticleEntity toEntity() {
    return AddArticleEntity(id: id, firstName: firstName, lastName: lastName);
  }
  }
