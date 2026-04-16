import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:articlelab1/features/add_article/domain/use_cases/add_article_use_case.dart';
import 'package:articlelab1/features/add_article/presentation/cubit/add_article_state.dart';

class AddArticleCubit extends Cubit<AddArticleState> {
  final AddArticleUseCase _addArticleUseCase;

  AddArticleCubit(this._addArticleUseCase) : super(AddArticleInitialState());

  Future<void> getAddArticleMethod({required String title, required String link}) async {
    final result = await _addArticleUseCase.getAddArticle(title: title, link: link);
    result.when(
      (success) {
        emit(AddArticleSuccessState());
      },
      (whenError) {
        emit(AddArticleErrorState(message: whenError.toString()));
      },
    );
  }

  @override
  Future<void> close() {
    //here is when close cubit
    return super.close();
  }
}
