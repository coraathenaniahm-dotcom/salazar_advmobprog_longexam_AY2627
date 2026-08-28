import 'user.dart';

class Comment {
  final int id;
  final int postId;
  final User author;
  final String content;
  final int likes;

  const Comment({
    required this.id,
    required this.postId,
    required this.author,
    required this.content,
    this.likes = 0,
  });

  factory Comment.fromJson(Map<String, dynamic> json) {
    return Comment(
      id: (json['id'] as num?)?.toInt() ?? 0,
      postId: (json['postId'] as num?)?.toInt() ?? 0,
      author: User.fromJson(json['user'] as Map<String, dynamic>? ?? {}),
      content: json['body'] as String? ?? '',
      likes: (json['likes'] as num?)?.toInt() ?? 0,
    );
  }
}