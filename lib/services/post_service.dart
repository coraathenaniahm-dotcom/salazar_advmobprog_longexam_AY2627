import 'dart:convert';

import 'package:http/http.dart' as http;

import '../constants.dart';
import '../models/comment.dart';
import '../models/post.dart';

class PostService {
  Future<List<Post>> getPosts({int limit = 30, int skip = 0}) async {
    // Load posts with pagination.
    final uri = Uri.parse('$host/posts?limit=$limit&skip=$skip');
    final response = await http.get(
      uri,
      headers: {'Content-Type': 'application/json'},
    );

    _ensureSuccess(response, 'load posts');
    return _postsFromResponse(response.body);
  }

  Future<Post> getPost(int postId) async {
    final response = await http.get(Uri.parse('$host/posts/$postId'));
    _ensureSuccess(response, 'load post');
    return Post.fromJson(jsonDecode(response.body));
  }

  Future<List<Post>> searchPosts(String query) async {
    final response = await http.get(
      Uri.parse('$host/posts/search').replace(queryParameters: {'q': query}),
    );
    _ensureSuccess(response, 'search posts');
    return _postsFromResponse(response.body);
  }

  Future<List<Post>> getSortedPosts({
    String sortBy = 'title',
    String order = 'asc',
    int? limit,
    int? skip,
    List<String>? select,
  }) async {
    final query = <String, String>{
      'sortBy': sortBy,
      'order': order,
      if (limit != null) 'limit': '$limit',
      if (skip != null) 'skip': '$skip',
      if (select != null) 'select': select.join(','),
    };
    final response = await http.get(
      Uri.parse('$host/posts').replace(queryParameters: query),
    );
    _ensureSuccess(response, 'load sorted posts');
    return _postsFromResponse(response.body);
  }

  Future<List<String>> getTags() async {
    final response = await http.get(Uri.parse('$host/posts/tags'));
    _ensureSuccess(response, 'load post tags');
    return (jsonDecode(response.body) as List<dynamic>).cast<String>();
  }

  Future<List<String>> getTagList() async {
    final response = await http.get(Uri.parse('$host/posts/tag-list'));
    _ensureSuccess(response, 'load post tag list');
    return (jsonDecode(response.body) as List<dynamic>).cast<String>();
  }

  Future<List<Post>> getPostsByTag(String tag) async {
    final response = await http.get(Uri.parse('$host/posts/tag/$tag'));
    _ensureSuccess(response, 'load posts by tag');
    return _postsFromResponse(response.body);
  }

  Future<List<Post>> getPostsByUser(int userId) async {
    final response = await http.get(Uri.parse('$host/posts/user/$userId'));
    _ensureSuccess(response, 'load posts by user');
    return _postsFromResponse(response.body);
  }

  Future<List<Comment>> getComments(int postId) async {
    final response = await http.get(Uri.parse('$host/posts/$postId/comments'));
    _ensureSuccess(response, 'load post comments');
    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final comments = data['comments'] as List<dynamic>? ?? const [];
    return comments
        .map((comment) => Comment.fromJson(comment as Map<String, dynamic>))
        .toList();
  }

  Future<Post> addPost({
    required String title,
    required String body,
    required int userId,
  }) async {
    return _mutatePost('/posts/add', {
      'title': title,
      'body': body,
      'userId': userId,
    }, 'add post');
  }

  Future<Post> updatePost(int postId, Map<String, dynamic> changes) async {
    return _mutatePost('/posts/$postId', changes, 'update post', method: 'PUT');
  }

  Future<Post> deletePost(int postId) async {
    final response = await http.delete(Uri.parse('$host/posts/$postId'));
    _ensureSuccess(response, 'delete post');
    return Post.fromJson(jsonDecode(response.body));
  }

  List<Post> _postsFromResponse(String body) {
    final data = jsonDecode(body) as Map<String, dynamic>;
    final posts = data['posts'] as List<dynamic>? ?? const [];
    return posts
        .map((post) => Post.fromJson(post as Map<String, dynamic>))
        .toList();
  }

  Future<Post> _mutatePost(
    String path,
    Map<String, dynamic> body,
    String action, {
    String method = 'POST',
  }) async {
    final response = await (method == 'POST'
        ? http.post(
            Uri.parse('$host$path'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode(body),
          )
        : http.put(
            Uri.parse('$host$path'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode(body),
          ));
    _ensureSuccess(response, action);
    return Post.fromJson(jsonDecode(response.body));
  }

  void _ensureSuccess(http.Response response, String action) {
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception('Failed to $action (${response.statusCode})');
    }
  }
}