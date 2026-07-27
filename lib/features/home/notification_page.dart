import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';
import '../../data/mock/mock_home.dart';
import '../../data/models.dart';
import '../../shared/widgets/app_card.dart';
import '../../shared/widgets/app_scaffold.dart';
import '../../shared/widgets/empty_state_view.dart';

/// 홈 우상단 종 아이콘 → 알림 목록.
///
/// **목록형 화면의 표준 예시다.** 새 목록 화면은 이 구조를 그대로 따른다.
/// - `Scaffold` 대신 [AppScaffold]
/// - 자체 스크롤 위젯을 쓰므로 `scrollable: false`, `padded: false`
/// - 패딩은 직접 조합하지 말고 [AppSpacing.screenPadding]
/// - 결과 0건이면 [EmptyStateView]
class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    const List<AppNotification> items = MockHome.notifications;

    return AppScaffold(
      title: '알림',
      scrollable: false,
      padded: false,
      body: items.isEmpty
          ? const EmptyStateView(
              message: '도착한 알림이 없어요',
              icon: Icons.notifications_off_outlined,
            )
          : ListView.builder(
              padding: AppSpacing.screenPadding,
              itemCount: items.length,
              itemBuilder: (BuildContext context, int index) {
                return _NotificationTile(item: items[index]);
              },
            ),
    );
  }
}

class _NotificationTile extends StatelessWidget {
  const _NotificationTile({required this.item});

  final AppNotification item;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      margin: const EdgeInsets.only(bottom: 8),
      color: item.isUnread ? AppColors.primarySoft : AppColors.surface,
      borderColor: item.isUnread ? AppColors.primarySoft : AppColors.border,
      onTap: () {},
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Container(
            width: 38,
            height: 38,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: item.iconColor.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(item.icon, size: 18, color: item.iconColor),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        item.title,
                        style: AppTextStyles.body.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    Text(item.timeAgo, style: AppTextStyles.captionTiny),
                  ],
                ),
                const SizedBox(height: 4),
                Text(item.message, style: AppTextStyles.caption),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
