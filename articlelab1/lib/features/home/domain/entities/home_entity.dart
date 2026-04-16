import 'package:equatable/equatable.dart';

class HomeEntity extends Equatable {
  final String id;
  final String title;
  final String link;

  const HomeEntity({required this.id, required this.title, required this.link});

  @override
  List<Object?> get props => [id, title, link];
}
