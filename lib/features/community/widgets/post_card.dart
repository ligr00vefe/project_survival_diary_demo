import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../data/models.dart';

/// 커뮤니티 목록의 게시글 카드.
/// 좋아요/댓글/팔로우는 제외 기능이므로 수치는 표시 전용이다.
class PostCard extends StatelessWidget {
  const PostCard({super.key, required this.post, this.onTap});

  final CommunityPost post;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
        decoration: const BoxDecoration(
          color: AppColors.surface,
          border: Border(bottom: BorderSide(color: AppColors.divider, width: 8)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            _AuthorRow(post: post),
            const SizedBox(height: 12),
            Text(
              post.title,
              style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 6),
            Text(
              post.body,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.caption,
            ),
            if (post.thumbnailColors.isNotEmpty) ...<Widget>[
              const SizedBox(height: 12),
              _ThumbnailRow(colors: post.thumbnailColors),
            ],
            const SizedBox(height: 12),
            Wrap(
              spacing: 6,
              runSpacing: 4,
              children: post.hashtags
                  .map(
                    (String tag) => Text(
                      tag,
                      style: AppTextStyles.captionTiny.copyWith(
                        fontWeight: FontWeight.w600,
                        color: AppColors.primary,
                      ),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 10),
            _FooterRow(post: post),
          ],
        ),
      ),
    );
  }
}

class _AuthorRow extends StatelessWidget {
  const _AuthorRow({required this.post});

  final CommunityPost post;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Container(
          width: 34,
          height: 34,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: post.authorColor,
            shape: BoxShape.circle,
          ),
          child: Text(
            post.authorEmoji,
            style: const TextStyle(fontSize: 17),
          ),
        ),
        const SizedBox(width: 10),
        Text(
          post.author,
          style: AppTextStyles.caption.copyWith(
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(width: 8),
        Text(post.timeAgo, style: AppTextStyles.captionTiny),
        const Spacer(),
        const Icon(Icons.more_horiz, size: 18, color: AppColors.textTertiary),
      ],
    );
  }
}

class _ThumbnailRow extends StatelessWidget {
  const _ThumbnailRow({required this.colors});

  final List<Color> colors;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 78,
      child: Row(
        children: colors.map((Color color) {
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: Container(
              width: 96,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.image_outlined,
                size: 22,
                color: Colors.white70,
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _FooterRow extends StatelessWidget {
  const _FooterRow({required this.post});

  final CommunityPost post;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        const Icon(
          Icons.favorite_border_rounded,
          size: 16,
          color: AppColors.textTertiary,
        ),
        const SizedBox(width: 4),
        Text('${post.likeCount}', style: AppTextStyles.captionTiny),
        const SizedBox(width: 14),
        const Icon(
          Icons.chat_bubble_outline_rounded,
          size: 15,
          color: AppColors.textTertiary,
        ),
        const SizedBox(width: 4),
        Text('${post.commentCount}', style: AppTextStyles.captionTiny),
        const Spacer(),
        const Icon(
          Icons.bookmark_border_rounded,
          size: 17,
          color: AppColors.textTertiary,
        ),
      ],
    );
  }
}
