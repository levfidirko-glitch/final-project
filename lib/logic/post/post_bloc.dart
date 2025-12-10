import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models/repositories/news_repository.dart';
import 'post_event.dart';
import 'post_state.dart';

class PostBloc extends Bloc<PostEvent, PostState> {
  final NewsRepository _repository;

  PostBloc(this._repository) : super(PostInitial()) {
    on<LoadPostEvent>(_onLoad);
  }

  Future<void> _onLoad(
      LoadPostEvent event, Emitter<PostState> emit) async {
    emit(PostLoading());
    try {
      final post = await _repository.fetchPost(event.id);
      emit(PostLoaded(post));
    } catch (e) {
      emit(PostError(e.toString()));
    }
  }
}
