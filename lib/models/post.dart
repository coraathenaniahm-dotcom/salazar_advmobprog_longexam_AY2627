class Post {
  final int id;
  final int postId;
  final int userId;
  final String title;
  final String body;
  final List<String> tags;
  final int likes;
  final int dislikes;
  final int comments;
  final String createdAt;
  final String updatedAt;

  const Post({
    required this.id,
    required this.postId,
    required this.userId,
    this.title = '',
    required this.body,
    this.tags = const [],
    required this.likes,
    required this.dislikes,
    this.comments = 0,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Post.fromJson(Map<String, dynamic> json) {
    final reactions = json['reactions'] as Map<String, dynamic>?;

    return Post(
      id: (json['id'] as num?)?.toInt() ?? 0,
      postId: (json['postId'] ?? json['post_id'] as num?)?.toInt() ?? 0,
      userId: (json['userId'] ?? json['user_id'] as num?)?.toInt() ?? 0,
      title: json['title'] as String? ?? '',
      body: json['body'] as String? ?? '',
      tags: (json['tags'] as List<dynamic>?)?.cast<String>() ?? const [],
      likes: (json['likes'] ?? reactions?['likes'] as num?)?.toInt() ?? 0,
      dislikes:
          (json['dislikes'] ?? reactions?['dislikes'] as num?)?.toInt() ?? 0,
        comments: (json['comments'] as num?)?.toInt() ?? 0,
      createdAt: json['createdAt'] as String? ?? json['created_at'] as String? ?? '',
      updatedAt: json['updatedAt'] as String? ?? json['updated_at'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'postId': postId,
      'userId': userId,
      'title': title,
      'body': body,
      'tags': tags,
      'reactions': {
        'likes': likes,
        'dislikes': dislikes,
      },
      'comments': comments,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
    };
  }
}