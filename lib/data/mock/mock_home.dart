import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../models.dart';

/// 홈 화면 더미 데이터. **담당: 홈**
///
/// 이 파일은 홈 담당자만 수정한다. 다른 기능 담당자는 읽기만 한다.
/// - 소비처: `features/home/`, `features/diary/budget_setting_page.dart`(budget)
class MockHome {
  MockHome._();

  static const String userName = '생존러';

  // ── 예산 요약 (홈 히어로 카드 · 예산 설정 화면 공용) ─────────────
  static const BudgetSummary budget = BudgetSummary(
    dailyLimit: 35000,
    remaining: 23500,
    weeklySpent: 23500,
    weeklyLimit: 35000,
    daysLeft: 7,
    todaySpent: 11500,
    todaySaved: 8000,
    todaySpentDiff: 1500,
    todaySavedDiff: 2000,
    topCategory: ExpenseCategory.food,
    topCategoryAmount: 4500,
  );

  // ── 절약 팁 카드 ────────────────────────────────────────────
  static const String savingTipTitle = '점심은 도시락으로!';
  static const String savingTipBody = '한 끼 5,000원 절약 가능해요.';

  // ── 알림 목록 ───────────────────────────────────────────────
  static const List<AppNotification> notifications = <AppNotification>[
    AppNotification(
      id: 'n1',
      title: '결제 내역이 감지되었어요',
      message: '스타벅스 5,000원 · 지출 등록이 필요해요',
      timeAgo: '10분 전',
      icon: Icons.notifications_active,
      iconColor: AppColors.primary,
      isUnread: true,
    ),
    AppNotification(
      id: 'n2',
      title: '예산 한도 임박 알림',
      message: '이번 주 예산의 67%를 사용했어요',
      timeAgo: '1시간 전',
      icon: Icons.warning_amber_rounded,
      iconColor: AppColors.danger,
      isUnread: true,
    ),
    AppNotification(
      id: 'n3',
      title: '마감 임박 정책',
      message: '청년내일저축계좌 신청이 2주 남았어요',
      timeAgo: '어제',
      icon: Icons.campaign_outlined,
      iconColor: AppColors.warning,
      isUnread: false,
    ),
    AppNotification(
      id: 'n4',
      title: '이번 달 절약 리포트',
      message: '지난달보다 12% 더 썼어요. 개선 포인트를 확인해보세요',
      timeAgo: '3일 전',
      icon: Icons.insights_outlined,
      iconColor: AppColors.info,
      isUnread: false,
    ),
  ];
}
