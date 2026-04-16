import 'package:equatable/equatable.dart';
import 'package:articlelab1/features/home/domain/entities/home_entity.dart';

abstract class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object?> get props => [];
}

class HomeInitialState extends HomeState {}

class HomeSuccessState extends HomeState {
  final List<HomeEntity> articles;

  const HomeSuccessState({required this.articles});

  @override
  List<Object?> get props => [articles];
}

class HomeErrorState extends HomeState {
  final String message;

  const HomeErrorState({required this.message});

  @override
  List<Object?> get props => [message];
}
