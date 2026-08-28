import 'package:flutter/material.dart';
import '../widgets/custom_font.dart';
import '../models/comment.dart';
import '../services/comment_service.dart';
import '../services/user_service.dart';

class DetailScreen extends StatefulWidget {
  final int postId;
  final String userName;
  final String avatarUrl;
  final String postContent;
  final String date;
  final String imageUrl;
  final int numLikes;
  final int numComments;

  const DetailScreen({
    super.key,
    this.postId = 1,
    required this.userName,
    required this.avatarUrl,
    required this.postContent,
    required this.date,
    required this.imageUrl,
    required this.numLikes,
    required this.numComments,
  });

  @override
  _DetailScreenState createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  final CommentService _commentService = CommentService();
  final UserService _userService = UserService();
  final TextEditingController _commentController = TextEditingController();
  late Future<List<Comment>> _commentsFuture;
  final List<Comment> _addedComments = [];
  late bool _isLiked;
  late int _likesCount;
  late int _commentsCount;

  @override
  void initState() {
    super.initState();
    _isLiked = false; 
    _likesCount = widget.numLikes;
    _commentsCount = widget.numComments;
    _commentsFuture = _commentService.getCommentsByPost(widget.postId);
  }

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  Future<void> _addComment() async {
    final body = _commentController.text.trim();
    if (body.isEmpty) return;

    try {
      final userId = await _userService.getSavedUserId();
      final comment = await _commentService.addComment(
        body: body,
        postId: widget.postId,
        userId: userId,
      );
      if (!mounted) return;
      _commentController.clear();
      setState(() {
        _addedComments.add(comment);
        _commentsCount++;
      });
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Unable to add comment')),
      );
    }
  }

  void _toggleLike() {
    setState(() {
      if (_isLiked) {
        _likesCount--;
      } else {
        _likesCount++;
      }
      _isLiked = !_isLiked;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 1,
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.black),
        title: CustomFont(
          text: "Post",
          fontSize: 18,
          color: Colors.black,
          fontWeight: FontWeight.bold,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  spreadRadius: 1,
                  blurRadius: 8,
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 32, 
                        backgroundImage: NetworkImage(widget.avatarUrl),
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomFont(
                            text: widget.userName,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                          CustomFont(
                            text: widget.date,
                            fontSize: 12,
                            color: Colors.grey[700]!,
                          ),
                        ],
                      ),
                      const Spacer(),
                      const Icon(Icons.more_horiz),
                    ],
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: CustomFont(
                    text: widget.postContent,
                    fontSize: 15,
                    color: Colors.black87,
                  ),
                ),

                const SizedBox(height: 6), 

                if (widget.imageUrl.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Image.network(
                      widget.imageUrl,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),

                const SizedBox(height: 6), 

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Row(
                    children: [
                      CustomFont(
                        text: "$_likesCount Likes",
                        fontSize: 13,
                        color: Colors.grey[700]!,
                      ),
                      const SizedBox(width: 6), 
                      CustomFont(
                        text: "$_commentsCount Comments",
                        fontSize: 13,
                        color: Colors.grey[700]!,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 6), 

                
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4.0),
                  child: Row(
                    children: [
                      Expanded(
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: TextButton.icon(
                            onPressed: _toggleLike,
                            icon: Icon(
                              _isLiked ? Icons.thumb_up : Icons.thumb_up_alt_outlined,
                              color: _isLiked ? Colors.blue : Colors.grey, 
                              size: 40, 
                            ),
                            label: CustomFont(
                              text: 'Like',
                              fontSize: 20,  
                              color: Colors.grey[800]!,
                            ),
                            style: TextButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 12), 
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Center(
                          child: TextButton.icon(
                            onPressed: () => _commentController.selection =
                                TextSelection.collapsed(
                                  offset: _commentController.text.length,
                                ),
                            icon: const Icon(Icons.comment_outlined, color: Colors.grey, size: 40), // Increased size
                            label: CustomFont(
                              text: 'Comment',
                              fontSize: 20, 
                              color: Colors.grey[800]!,
                            ),
                            style: TextButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 12), 
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: TextButton.icon(
                            onPressed: () {
                        
                            },
                            icon: const Icon(Icons.share_outlined, color: Colors.grey, size: 40), 
                            label: CustomFont(
                              text: 'Share',
                              fontSize: 20,  
                              color: Colors.grey[800]!,
                            ),
                            style: TextButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 12), 
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16), 

                FutureBuilder<List<Comment>>(
                  future: _commentsFuture,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Padding(
                        padding: EdgeInsets.all(12),
                        child: Center(child: CircularProgressIndicator()),
                      );
                    }
                    final comments = [
                      ...?snapshot.data,
                      ..._addedComments,
                    ];
                    if (comments.isEmpty) {
                      return const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 12),
                        child: Text('No comments yet'),
                      );
                    }
                    return Column(
                      children: comments
                          .map(
                            (comment) => ListTile(
                              leading: const CircleAvatar(
                                child: Icon(Icons.person),
                              ),
                              title: Text(comment.author.username.isEmpty
                                  ? 'User'
                                  : comment.author.username),
                              subtitle: Text(comment.content),
                              trailing: Text('${comment.likes}'),
                            ),
                          )
                          .toList(),
                    );
                  },
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Row(
                    children: [
                      const Icon(Icons.person, size: 20, color: Colors.pink), 
                      const SizedBox(width: 8),
                      Expanded(
                        child: Container(
                          height: 45, 
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          decoration: BoxDecoration(
                            color: Colors.pink[50],  
                            borderRadius: BorderRadius.circular(20),
                          ),
                          alignment: Alignment.center,
                          child: TextField(
                            controller: _commentController,
                            textInputAction: TextInputAction.send,
                            onSubmitted: (_) => _addComment(),
                            decoration: InputDecoration(
                              hintText: "Write a comment...",
                              border: InputBorder.none,
                              isDense: true,
                            ),
                            style: TextStyle(fontSize: 14, height: 1.1),
                          ),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.send, color: Colors.pink),
                        onPressed: _addComment,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
