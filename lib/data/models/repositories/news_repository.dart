import 'package:dio/dio.dart';

import '../post_model.dart';
import '../services/api_client.dart';

class NewsRepository {
  late final ApiClient _client;

  NewsRepository() {
    final dio = Dio();
    _client = ApiClient(dio);
  }

  Future<List<PostModel>> fetchPosts() => _client.getPosts();

  Future<PostModel> fetchPost(int id) => _client.getPost(id);
}
