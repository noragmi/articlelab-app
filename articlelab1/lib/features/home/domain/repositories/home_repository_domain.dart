import 'package:multiple_result/multiple_result.dart';
import 'package:articlelab1/core/errors/failure.dart';
import 'package:articlelab1/features/home/domain/entities/home_entity.dart';

abstract class HomeRepositoryDomain {
  Future<Result<List<HomeEntity>, Failure>> getHome();
}
