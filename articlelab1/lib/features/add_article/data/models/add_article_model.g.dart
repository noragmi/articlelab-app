// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_article_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AddArticleModel _$AddArticleModelFromJson(Map<String, dynamic> json) =>
    _AddArticleModel(
      id: (json['id'] as num).toInt(),
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
    );

Map<String, dynamic> _$AddArticleModelToJson(_AddArticleModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
    };
