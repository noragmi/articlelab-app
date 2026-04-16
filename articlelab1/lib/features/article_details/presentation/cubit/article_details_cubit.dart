import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:articlelab1/features/article_details/domain/use_cases/article_details_use_case.dart';
import 'package:articlelab1/features/article_details/presentation/cubit/article_details_state.dart';

class ArticleDetailsCubit extends Cubit<ArticleDetailsState> {
  final ArticleDetailsUseCase _articleDetailsUseCase;

  ArticleDetailsCubit(this._articleDetailsUseCase) : super(ArticleDetailsInitialState());

  Future<void> getArticleDetailsMethod() async {
    final result = await _articleDetailsUseCase.getArticleDetails();
    result.when(
      (success) {
        //here is when success result
      },
      (whenError) {
       //here is when error result
      },
    );
  }

  @override
  Future<void> close() {
    //here is when close cubit
    return super.close();
  }
}
