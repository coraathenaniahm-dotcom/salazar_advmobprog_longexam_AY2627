import 'dart:convert';

import 'package:http/http.dart' as http;

import '../constants.dart';
import '../models/comment.dart';

class CommentService {
  Future<List<Comment>> getComments({int limit = 30, int skip = 0}) async {
    final response = await http.get(
      Uri.parse('$host/comments?limit=$limit&skip=$skip'),
    );
    _ensureSuccess(response, 'load comments');
    return _commentsFromResponse(response.body);
  }

  Future<Comment> getComment(int commentId) async {
    final response = await http.get(Uri.parse('$host/comments/$commentId'));
    _ensureSuccess(response, 'load comment');
    return Comment.fromJson(jsonDecode(response.body));
  }

  Future<List<Comment>> getCommentsByPost(int postId) async {
    // Load comments that belong to one post.
    final response = await http.get(Uri.parse('$host/comments/post/$postId'));
    _ensureSuccess(response, 'load post comments');
    return _commentsFromResponse(response.body);
  }

  Future<Comment> addComment({
    required String body,
    required int postId,
    required int userId,
  }) async {
    // DummyJSON returns the new comment but does not save it permanently.
    final response = await http.post(
      Uri.parse('$host/comments/add'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'body': body, 'postId': postId, 'userId': userId}),
    );
    _ensureSuccess(response, 'add comment');
    return Comment.fromJson(jsonDecode(response.body));
  }

  Future<Comment> updateComment(
    int commentId,
    Map<String, dynamic> changes,
  ) async {
    final response = await http.put(
      Uri.parse('$host/comments/$commentId'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(changes),
    );
    _ensureSuccess(response, 'update comment');
    return Comment.fromJson(jsonDecode(response.body));
  }

  Future<Comment> deleteComment(int commentId) async {
    final response = await http.delete(Uri.parse('$host/comments/$commentId'));
    _ensureSuccess(response, 'delete comment');
    return Comment.fromJson(jsonDecode(response.body));
  }

  List<Comment> _commentsFromResponse(String body) {
    final data = jsonDecode(body) as Map<String, dynamic>;
    final comments = data['comments'] as List<dynamic>? ?? const [];
    return comments
        .map((comment) => Comment.fromJson(comment as Map<String, dynamic>))
        .toList();
  }

  void _ensureSuccess(http.Response response, String action) {
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception('Failed to $action (${response.statusCode})');
    }
  }
}