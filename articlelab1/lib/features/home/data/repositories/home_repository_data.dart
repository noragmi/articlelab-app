import 'package:articlelab1/features/home/data/models/home_model.dart';
import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:articlelab1/core/errors/network_exceptions.dart';
import 'package:articlelab1/core/errors/failure.dart';
import 'package:articlelab1/features/home/domain/entities/home_entity.dart';
import 'package:articlelab1/features/home/data/datasources/home_remote_data_source.dart';
import 'package:articlelab1/features/home/domain/repositories/home_repository_domain.dart';

@LazySingleton(as: HomeRepositoryDomain)
class HomeRepositoryData implements HomeRepositoryDomain {
  final BaseHomeRemoteDataSource remoteDataSource;

  HomeRepositoryData(this.remoteDataSource);

  @override
  Future<Result<List<HomeEntity>, Failure>> getHome() async {
    try {
      final response = await remoteDataSource.getHome();

      return Success(response.map((article) => article.toEntity()).toList());
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }
}
