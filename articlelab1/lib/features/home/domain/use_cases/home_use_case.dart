import 'package:multiple_result/multiple_result.dart';
import 'package:injectable/injectable.dart';
import 'package:articlelab1/core/errors/failure.dart';
import 'package:articlelab1/features/home/domain/entities/home_entity.dart';
import 'package:articlelab1/features/home/domain/repositories/home_repository_domain.dart';

@lazySingleton
class HomeUseCase {
  final HomeRepositoryDomain _repositoryData;

  HomeUseCase(this._repositoryData);

  Future<Result<List<HomeEntity>, Failure>> getHome() async {
    return _repositoryData.getHome();
  }
}