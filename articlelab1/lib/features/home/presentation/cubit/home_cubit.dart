import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:articlelab1/features/home/domain/use_cases/home_use_case.dart';
import 'package:articlelab1/features/home/presentation/cubit/home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final HomeUseCase _homeUseCase;

  HomeCubit(this._homeUseCase) : super(HomeInitialState());

  Future<void> getHomeMethod() async {
    final result = await _homeUseCase.getHome();
    result.when(
      (success) {
        emit(HomeSuccessState(articles: success));
      },
      (whenError) {
        emit(HomeErrorState(message: whenError.toString()));
      },
    );
  }

  @override
  Future<void> close() {
    //here is when close cubit
    return super.close();
  }
}
