import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../data/models.dart';
import '../../../shared/widgets/app_card.dart';

/// 맞춤 정책 목록의 카드 1건.
class PolicyCard extends StatelessWidget {
  const PolicyCard({
    super.key,
    required this.policy,
    this.onTap,
    this.onNotInterested,
  });

  final Policy policy;
  final VoidCallback? onTap;
  final VoidCallback? onNotInterested;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.fromLTRB(14, 14, 8, 14),
      onTap: onTap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Column(
            children: <Widget>[
              Container(
                width: 42,
                height: 42,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: policy.iconColor.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Icon(policy.icon, size: 20, color: policy.iconColor),
              ),
              const SizedBox(height: 5),
              Text(policy.tag, style: AppTextStyles.captionTiny),
            ],
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  policy.title,
                  style: AppTextStyles.body.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 3),
                Text(policy.summary, style: AppTextStyles.captionTiny),
                const SizedBox(height: 10),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: <Widget>[
                    Text(
                      policy.expectedAmountLabel,
                      style: AppTextStyles.amount.copyWith(
                        color: AppColors.primary,
                        fontSize: 17,
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Padding(
                      padding: EdgeInsets.only(bottom: 2),
                      child: Text('지원 예상', style: AppTextStyles.captionTiny),
                    ),
                    const Spacer(),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 2),
                      child: Text(
                        '신청 마감 ${policy.deadline}',
                        style: AppTextStyles.captionTiny,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          _NotInterestedMenu(onSelected: onNotInterested),
        ],
      ),
    );
  }
}

/// 흐름도 [2. 청년정책 흐름]의 "관심 없음 → 추천 목록에서 제외" 진입점.
class _NotInterestedMenu extends StatelessWidget {
  const _NotInterestedMenu({this.onSelected});

  final VoidCallback? onSelected;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      padding: EdgeInsets.zero,
      iconSize: 18,
      icon: const Icon(Icons.more_vert, color: AppColors.textTertiary),
      onSelected: (_) => onSelected?.call(),
      itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
        const PopupMenuItem<String>(
          value: 'not_interested',
          child: Text('관심 없음', style: AppTextStyles.body),
        ),
      ],
    );
  }
}
