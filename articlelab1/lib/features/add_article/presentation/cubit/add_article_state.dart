import 'package:equatable/equatable.dart';

abstract class AddArticleState extends Equatable {
  const AddArticleState();

  @override
  List<Object?> get props => [];
}

class AddArticleInitialState extends AddArticleState {}
class AddArticleSuccessState extends AddArticleState {}

class AddArticleErrorState extends AddArticleState {
  final String message;
  const AddArticleErrorState({required this.message});
  @override
  List<Object?> get props => [message];
}

