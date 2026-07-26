import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../data/models.dart';

/// 커뮤니티 목록 > 게시글 선택 → 게시글 상세 (읽기 전용).
/// 흐름도 [5. 커뮤니티 조회 흐름]의 마지막 단계.
class PostDetailPage extends StatelessWidget {
  const PostDetailPage({super.key, required this.post});

  final CommunityPost post;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(title: const Text('게시글')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
        children: <Widget>[
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.primarySoft,
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              post.category,
              textAlign: TextAlign.center,
              style: AppTextStyles.captionTiny.copyWith(
                fontWeight: FontWeight.w700,
                color: AppColors.primaryDeep,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(post.title, style: AppTextStyles.title),
          const SizedBox(height: 14),
          Row(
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
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    post.author,
                    style: AppTextStyles.caption.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  Text(post.timeAgo, style: AppTextStyles.captionTiny),
                ],
              ),
            ],
          ),
          const SizedBox(height: 18),
          const Divider(),
          const SizedBox(height: 18),
          Text(post.body, style: AppTextStyles.body.copyWith(height: 1.7)),
          if (post.thumbnailColors.isNotEmpty) ...<Widget>[
            const SizedBox(height: 18),
            ...post.thumbnailColors.map(
              (Color color) => Container(
                height: 168,
                margin: const EdgeInsets.only(bottom: 10),
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.image_outlined,
                  size: 28,
                  color: Colors.white70,
                ),
              ),
            ),
          ],
          const SizedBox(height: 18),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: post.hashtags.map((String tag) {
              return Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: AppColors.primarySoft,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  tag,
                  style: AppTextStyles.captionTiny.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppColors.primaryDeep,
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 22),
          const Divider(),
          const SizedBox(height: 14),
          // 좋아요/댓글은 제외 기능 — 수치만 노출한다.
          Row(
            children: <Widget>[
              const Icon(
                Icons.favorite_border_rounded,
                size: 17,
                color: AppColors.textTertiary,
              ),
              const SizedBox(width: 5),
              Text('${post.likeCount}', style: AppTextStyles.caption),
              const SizedBox(width: 16),
              const Icon(
                Icons.chat_bubble_outline_rounded,
                size: 16,
                color: AppColors.textTertiary,
              ),
              const SizedBox(width: 5),
              Text('${post.commentCount}', style: AppTextStyles.caption),
            ],
          ),
        ],
      ),
    );
  }
}
