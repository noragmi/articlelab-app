// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'article_details_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ArticleDetailsModel _$ArticleDetailsModelFromJson(Map<String, dynamic> json) =>
    _ArticleDetailsModel(
      id: (json['id'] as num).toInt(),
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
    );

Map<String, dynamic> _$ArticleDetailsModelToJson(
  _ArticleDetailsModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'firstName': instance.firstName,
  'lastName': instance.lastName,
};
