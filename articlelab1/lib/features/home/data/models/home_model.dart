import 'package:articlelab1/features/home/domain/entities/home_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'home_model.freezed.dart';
part 'home_model.g.dart';

@freezed
abstract class HomeModel with _$HomeModel {
  const factory HomeModel({
    required String id,
    required String title,
    required String link,
  }) = _HomeModel;

  factory HomeModel.fromJson(Map<String, Object?> json) =>
      _$HomeModelFromJson(json);
}

extension HomeModelMapper on HomeModel {
  HomeEntity toEntity() {
    return HomeEntity(id: id, title: title, link: link);
  }
}
