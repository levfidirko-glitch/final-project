import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models/repositories/news_repository.dart';
import 'news_event.dart';
import 'news_state.dart';

class NewsBloc extends Bloc<NewsEvent, NewsState> {
  final NewsRepository _repository;

  NewsBloc(this._repository) : super(NewsInitial()) {
    on<LoadNewsEvent>(_onLoad);
  }

  Future<void> _onLoad(
      LoadNewsEvent event, Emitter<NewsState> emit) async {
    emit(NewsLoading());
    try {
      final posts = await _repository.fetchPosts();
      emit(NewsLoaded(posts));
    } catch (e) {
      emit(NewsError(e.toString()));
    }
  }
}
