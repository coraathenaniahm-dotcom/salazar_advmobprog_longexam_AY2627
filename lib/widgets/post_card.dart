import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import './constants.dart';

class PostCard extends StatefulWidget {
  final String userName;
  final String postContent;
  final int numLikes;
  final int numComments;
  final String date;
  final String avatarPath;
  final bool showImage;
  final String postImageUrl;

  const PostCard({
    super.key,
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
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  late int likeCount;
  bool isLiked = false;

  @override
  void initState() {
    super.initState();
    likeCount = widget.numLikes;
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

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final secondaryText = theme.colorScheme.onSurfaceVariant;

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 8.0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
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
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14.0,
                          color: theme.colorScheme.onSurface,
                        ),
                      ),
                      Text(
                        widget.date,
                        style: TextStyle(
                          fontSize: 12.0,
                          color: secondaryText,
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
            Text(
              widget.postContent,
              style: TextStyle(
                fontSize: 14.0,
                color: theme.colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 12.0),
            if (widget.showImage && widget.postImageUrl.isNotEmpty)
              ClipRRect(
                borderRadius: BorderRadius.circular(8.0),
                child: CachedNetworkImage(
                  imageUrl: widget.postImageUrl,
                  fit: BoxFit.cover,
                  height: 200,
                  width: double.infinity,
                  placeholder: (context, url) => Container(
                    color: Colors.grey[300],
                    height: 200,
                    child: const Center(
                      child: CircularProgressIndicator(),
                    ),
                  ),
                  errorWidget: (context, url, error) => Container(
                    color: Colors.grey[300],
                    height: 200,
                    child: const Center(
                      child: Icon(Icons.broken_image, color: Colors.grey),
                    ),
                  ),
                ),
              ),
            const SizedBox(height: 12.0),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '$likeCount Likes',
                  style: TextStyle(fontSize: 12.0, color: secondaryText),
                ),
                Text(
                  '${widget.numComments} Comments',
                  style: TextStyle(fontSize: 12.0, color: secondaryText),
                ),
              ],
            ),
            const SizedBox(height: 8.0),
            Divider(color: theme.dividerColor, thickness: 1.0),

            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 0.0),
              child: Row(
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
                    children: [
                      Icon(Icons.comment_outlined, size: 18.0, color: secondaryText),
                      SizedBox(width: 8.0),
                      Text(
                        'Comment',
                        style: TextStyle(
                          fontSize: 13.0,
                          color: secondaryText,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Icon(Icons.share_outlined, size: 18.0, color: secondaryText),
                      SizedBox(width: 8.0),
                      Text(
                        'Share',
                        style: TextStyle(
                          fontSize: 13.0,
                          color: secondaryText,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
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
                  child: Container(
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(20.0),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                    child: Text(
                      'Write a comment...',
                      style: TextStyle(fontSize: 14.0, color: secondaryText),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}