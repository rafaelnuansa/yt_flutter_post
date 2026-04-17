import 'package:dio/dio.dart';
import 'package:flutter_post/models/post_model.dart';
import 'package:flutter_post/services/api_service.dart';

class PostService extends ApiService {
  Future<List<Post>> getPosts() async {
    try {
      final response = await dio.get('/posts');

      List data = response.data['data'];

      return data.map((e) => Post.fromJson(e)).toList();
    } on DioException catch (e) {
      throw Exception('error : ${e.message}');
    }
  }

  Future<List<Post>> getPostById(int id) async {
    try {
      final response = await dio.get('/posts/$id');
      List data = response.data['data'];
      return data.map((e) => Post.fromJson(e)).toList();
    } on DioException catch (e) {
      throw Exception('error : ${e.message}');
    }
  }

  Future<bool> createPost(Post post) async {
    try {
      final response = await dio.post('/posts', data: post.toJson());
      // List data = response.data['data'];
      return response.statusCode == 201;
    } on DioException catch (e) {
      throw Exception('error : ${e.response?.data}');
    }
  }

  Future<bool> updatePost(int id, Post post) async {
    try {
      final response = await dio.put('/posts/$id', data: post.toJson());
      // List data = response.data['data'];
      return response.statusCode == 200;
    } on DioException catch (e) {
      throw Exception('error : ${e.response?.data}');
    }
  }

  Future<bool> deletePost(int id) async {
    try {
      final response = await dio.delete('/posts/$id');
      // List data = response.data['data'];
      return response.statusCode == 200;
    } on DioException catch (e) {
      throw Exception('error : ${e.response?.data}');
    }
  }
}
