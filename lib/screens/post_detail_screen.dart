import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../widgets/constants.dart';
import '../models/comment.dart';
import '../services/comment_service.dart';
import '../services/user_service.dart';

class PostDetailScreen extends StatefulWidget {
  final int postId;
  final String userName;
  final String postContent;
  final int numLikes;
  final int numComments;
  final String date;
  final String avatarPath;
  final bool showImage;
  final String postImageUrl;

  const PostDetailScreen({
    super.key,
    this.postId = 1,
    required this.userName,
    required this.postContent,
    required this.numLikes,
    required this.numComments,
    required this.date,
    required this.avatarPath,
    required this.showImage,
    this.postImageUrl = '',
  });

  @override
  State<PostDetailScreen> createState() => _PostDetailScreenState();
}

class _PostDetailScreenState extends State<PostDetailScreen> {
  final CommentService _commentService = CommentService();
  final UserService _userService = UserService();
  final TextEditingController _commentController = TextEditingController();
  late Future<List<Comment>> _commentsFuture;
  final List<Comment> _addedComments = [];
  late int likeCount;
  late int commentCount;
  bool isLiked = false;

  @override
  void initState() {
    super.initState();
    likeCount = widget.numLikes;
    commentCount = widget.numComments;
    _commentsFuture = _commentService.getCommentsByPost(widget.postId);
  }

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  void _toggleLike() {
    setState(() {
      if (isLiked) {
        likeCount--;
        isLiked = false;
      } else {
        likeCount++;
        isLiked = true;
      }
    });
  }

  Future<void> _addComment() async {
    final body = _commentController.text.trim();
    if (body.isEmpty) return;

    try {
      // Add the returned comment to the screen immediately.
      final userId = await _userService.getSavedUserId();
      final comment = await _commentService.addComment(
        body: body,
        postId: widget.postId,
        userId: userId,
      );
      _commentController.clear();
      setState(() {
        _addedComments.add(comment);
        commentCount++;
      });
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Unable to add comment')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: FB_PRIMARY,
        title: const Text('Post'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Card(
          margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 8.0),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // User Header
                Row(
                  children: [
                    CircleAvatar(
                      radius: 20,
                      backgroundImage: widget.avatarPath.isNotEmpty
                          ? CachedNetworkImageProvider(widget.avatarPath)
                          : null,
                      child: widget.avatarPath.isEmpty
                          ? const Icon(Icons.person)
                          : null,
                    ),
                    const SizedBox(width: 12.0),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.userName,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14.0,
                            ),
                          ),
                          Text(
                            widget.date,
                            style: const TextStyle(
                              fontSize: 12.0,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.more_vert),
                      onPressed: () {},
                    ),
                  ],
                ),
                const SizedBox(height: 12.0),
                // Post Content
                Text(
                  widget.postContent,
                  style: const TextStyle(fontSize: 14.0),
                ),
                const SizedBox(height: 12.0),
                // Post Image
                if (widget.showImage && widget.postImageUrl.isNotEmpty)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8.0),
                    child: CachedNetworkImage(
                      imageUrl: widget.postImageUrl,
                      fit: BoxFit.cover,
                      height: 300,
                      width: double.infinity,
                      placeholder: (context, url) => Container(
                        color: Colors.grey[300],
                        height: 300,
                        child: const Center(
                          child: CircularProgressIndicator(),
                        ),
                      ),
                      errorWidget: (context, url, error) => Container(
                        color: Colors.grey[300],
                        height: 300,
                        child: const Center(
                          child: Icon(Icons.broken_image, color: Colors.grey),
                        ),
                      ),
                    ),
                  ),
                const SizedBox(height: 12.0),
                // Like and Comment Stats
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '$likeCount Likes',
                      style: const TextStyle(fontSize: 12.0, color: FB_GREY),
                    ),
                    Text(
                      '$commentCount Comments',
                      style: const TextStyle(fontSize: 12.0, color: FB_GREY),
                    ),
                  ],
                ),
                const SizedBox(height: 8.0),
                // Divider
                Divider(color: Colors.grey[300], thickness: 1.0),
                // Like, Comment, Share Buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: _toggleLike,
                      child: Row(
                        children: [
                          Icon(
                            isLiked ? Icons.thumb_up : Icons.thumb_up_alt_outlined,
                            size: 18.0,
                            color: isLiked ? FB_PRIMARY : FB_GREY,
                          ),
                          const SizedBox(width: 8.0),
                          Text(
                            'Like',
                            style: TextStyle(
                              fontSize: 13.0,
                              color: isLiked ? FB_PRIMARY : FB_GREY,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Row(
                      children: const [
                        Icon(Icons.comment_outlined, size: 18.0, color: FB_GREY),
                        SizedBox(width: 8.0),
                        Text(
                          'Comment',
                          style: TextStyle(
                            fontSize: 13.0,
                            color: FB_GREY,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: const [
                        Icon(Icons.share_outlined, size: 18.0, color: FB_GREY),
                        SizedBox(width: 8.0),
                        Text(
                          'Share',
                          style: TextStyle(
                            fontSize: 13.0,
                            color: FB_GREY,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 12.0),
                FutureBuilder<List<Comment>>(
                  future: _commentsFuture,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Padding(
                        padding: EdgeInsets.symmetric(vertical: 16),
                        child: Center(child: CircularProgressIndicator()),
                      );
                    }
                    if (snapshot.hasError) {
                      return const Text('Comments unavailable');
                    }
                    final comments = [
                      ...?snapshot.data,
                      ..._addedComments,
                    ];
                    if (comments.isEmpty) return const Text('No comments yet');
                    return Column(
                      children: comments.map(_commentTile).toList(),
                    );
                  },
                ),
                const SizedBox(height: 12.0),
                Row(
                  children: [
                    const CircleAvatar(
                      radius: 16,
                      backgroundColor: FB_PRIMARY,
                      child: Icon(Icons.person, size: 18.0, color: Colors.white),
                    ),
                    const SizedBox(width: 12.0),
                    Expanded(
                      child: TextField(
                        controller: _commentController,
                        textInputAction: TextInputAction.send,
                        onSubmitted: (_) => _addComment(),
                        decoration: const InputDecoration(
                          hintText: 'Write a comment...',
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  IconButton(
                    icon: const Icon(Icons.send),
                    color: FB_PRIMARY,
                    onPressed: _addComment,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    ),
    );
  }

  Widget _commentTile(Comment comment) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: const CircleAvatar(
        radius: 16,
        backgroundColor: FB_LIGHT_PRIMARY,
        child: Icon(Icons.person, size: 18),
      ),
      title: Text(
        comment.author.username.isEmpty ? 'User' : comment.author.username,
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      subtitle: Text(comment.content),
      trailing: Text('${comment.likes}'),
    );
  }
}
