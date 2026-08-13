import 'package:dio/dio.dart';
import '../models/github_user_model.dart';
import '../models/github_repo_model.dart';

class ApiService {
  final Dio _dio = Dio(BaseOptions(
    baseUrl: 'https://api.github.com/',
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
  ));

  Future<GithubUser?> fetchUser(String username) async {
    try {
      final response = await _dio.get('users/$username');
      if (response.statusCode == 200) {
        return GithubUser.fromJson(response.data);
      }
      return null;
    } on DioException catch (_) {
      return null;
    }
  }

  Future<List<GithubRepo>> fetchRepos(String username) async {
    try {
      final response = await _dio.get('users/$username/repos');
      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data.map((json) => GithubRepo.fromJson(json)).toList();
      }
      return [];
    } on DioException catch (_) {
      return [];
    }
  }
}
