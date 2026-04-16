import 'package:equatable/equatable.dart';

abstract class ArticleDetailsState extends Equatable {
  const ArticleDetailsState();

  @override
  List<Object?> get props => [];
}

class ArticleDetailsInitialState extends ArticleDetailsState {}
class ArticleDetailsSuccessState extends ArticleDetailsState {}

class ArticleDetailsErrorState extends ArticleDetailsState {
  final String message;
  const ArticleDetailsErrorState({required this.message});
  @override
  List<Object?> get props => [message];
}

