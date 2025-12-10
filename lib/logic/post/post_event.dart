import 'package:equatable/equatable.dart';

abstract class PostEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadPostEvent extends PostEvent {
  final int id;

  LoadPostEvent(this.id);

  @override
  List<Object?> get props => [id];
}
