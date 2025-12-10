import 'package:equatable/equatable.dart';

import '../../data/models/post_model.dart';

abstract class NewsState extends Equatable {
  @override
  List<Object?> get props => [];
}

class NewsInitial extends NewsState {}

class NewsLoading extends NewsState {}

class NewsLoaded extends NewsState {
  final List<PostModel> posts;

  NewsLoaded(this.posts);

  @override
  List<Object?> get props => [posts];
}

class NewsError extends NewsState {
  final String message;

  NewsError(this.message);

  @override
  List<Object?> get props => [message];
}
