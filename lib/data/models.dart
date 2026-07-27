import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';

// 모델 정의. **공통 파일 — 자기 담당 구역에만 추가**
//
// 모델을 추가할 때는 파일 맨 아래가 아니라 아래 담당 구역 안에 넣는다.
// 구역을 지키면 서로 다른 줄이라 git 이 자동으로 합쳐준다.
// 담당 구분은 `docs/OWNERSHIP.md` 참조.

// ══ 공통 ═══════════════════ 여러 기능이 함께 쓴다. 변경 시 팀 합의 필요

/// 지출 카테고리. 지출 등록 / 통계 화면이 공유한다.
enum ExpenseCategory { food, cafe, transport, shopping, etc }

extension ExpenseCategoryX on ExpenseCategory {
  String get label => switch (this) {
        ExpenseCategory.food => '식비',
        ExpenseCategory.cafe => '카페',
        ExpenseCategory.transport => '교통',
        ExpenseCategory.shopping => '쇼핑',
        ExpenseCategory.etc => '기타',
      };

  IconData get icon => switch (this) {
        ExpenseCategory.food => Icons.restaurant,
        ExpenseCategory.cafe => Icons.local_cafe,
        ExpenseCategory.transport => Icons.directions_bus,
        ExpenseCategory.shopping => Icons.shopping_bag,
        ExpenseCategory.etc => Icons.more_horiz,
      };

  Color get color => switch (this) {
        ExpenseCategory.food => AppColors.categoryFood,
        ExpenseCategory.cafe => AppColors.categoryCafe,
        ExpenseCategory.transport => AppColors.categoryTransport,
        ExpenseCategory.shopping => AppColors.categoryShopping,
        ExpenseCategory.etc => AppColors.categoryEtc,
      };
}

// ══ 홈 ═════════════════════ 담당: 홈

/// 홈 대시보드 상단 예산 요약.
class BudgetSummary {
  const BudgetSummary({
    required this.dailyLimit,
    required this.remaining,
    required this.weeklySpent,
    required this.weeklyLimit,
    required this.daysLeft,
    required this.todaySpent,
    required this.todaySaved,
    required this.todaySpentDiff,
    required this.todaySavedDiff,
    required this.topCategory,
    required this.topCategoryAmount,
  });

  final int dailyLimit;
  final int remaining;
  final int weeklySpent;
  final int weeklyLimit;
  final int daysLeft;
  final int todaySpent;
  final int todaySaved;
  final int todaySpentDiff;
  final int todaySavedDiff;
  final ExpenseCategory topCategory;
  final int topCategoryAmount;

  double get weeklyProgress =>
      weeklyLimit == 0 ? 0 : (weeklySpent / weeklyLimit).clamp(0.0, 1.0);

  /// 한도의 80% 이상 소진 시 경고 배너를 노출한다.
  bool get isNearLimit => weeklyProgress >= 0.6;

  bool get isOverLimit => weeklySpent > weeklyLimit;
}

// ══ 절약 일기 ══════════════ 담당: 일기

/// 알림에서 자동 감지된 결제 내역.
class DetectedExpense {
  const DetectedExpense({
    required this.id,
    required this.merchant,
    required this.amount,
    required this.detectedAt,
    required this.category,
    required this.source,
  });

  final String id;
  final String merchant;
  final int amount;
  final String detectedAt;
  final ExpenseCategory category;
  final String source;
}

/// 가계부에 저장된 지출 한 건.
class Expense {
  const Expense({
    required this.id,
    required this.title,
    required this.amount,
    required this.category,
    required this.date,
    this.memo = '',
  });

  final String id;
  final String title;
  final int amount;
  final ExpenseCategory category;
  final DateTime date;
  final String memo;
}

/// 카테고리별 지출 통계 한 줄.
class CategoryStat {
  const CategoryStat({
    required this.category,
    required this.amount,
    required this.ratio,
  });

  final ExpenseCategory category;
  final int amount;
  final double ratio;
}

/// 월별 비교 차트의 한 그룹(카테고리 기준 전월/당월).
class MonthlyCompare {
  const MonthlyCompare({
    required this.category,
    required this.previous,
    required this.current,
  });

  final ExpenseCategory category;
  final int previous;
  final int current;
}

// ══ 청년 정책 ══════════════ 담당: 정책

/// 청년 정책 카드.
class Policy {
  const Policy({
    required this.id,
    required this.title,
    required this.summary,
    required this.expectedAmountLabel,
    required this.deadline,
    required this.tag,
    required this.icon,
    required this.iconColor,
    required this.organization,
    required this.target,
    required this.applyMethod,
    required this.documents,
  });

  final String id;
  final String title;
  final String summary;
  final String expectedAmountLabel;
  final String deadline;
  final String tag;
  final IconData icon;
  final Color iconColor;
  final String organization;
  final String target;
  final String applyMethod;
  final List<String> documents;
}

// ══ 절약 지도 ══════════════ 담당: 지도

/// 절약 지도 장소 유형.
enum PlaceType { goodPrice, publicFacility, publicParking }

extension PlaceTypeX on PlaceType {
  String get label => switch (this) {
        PlaceType.goodPrice => '착한가격업소',
        PlaceType.publicFacility => '공공시설',
        PlaceType.publicParking => '공영주차장',
      };

  Color get color => switch (this) {
        PlaceType.goodPrice => AppColors.pinGoodPrice,
        PlaceType.publicFacility => AppColors.pinPublic,
        PlaceType.publicParking => AppColors.pinParking,
      };

  IconData get icon => switch (this) {
        PlaceType.goodPrice => Icons.restaurant,
        PlaceType.publicFacility => Icons.account_balance,
        PlaceType.publicParking => Icons.local_parking,
      };
}

/// 절약 지도에 표시되는 장소.
class SavingPlace {
  const SavingPlace({
    required this.id,
    required this.name,
    required this.type,
    required this.address,
    required this.distanceKm,
    required this.basePrice,
    required this.rating,
    required this.openHours,
    required this.phone,
    required this.offsetX,
    required this.offsetY,
  });

  final String id;
  final String name;
  final PlaceType type;
  final String address;
  final double distanceKm;
  final int basePrice;
  final double rating;
  final String openHours;
  final String phone;

  /// 목업 지도 위 핀 위치(0~1 비율 좌표).
  final double offsetX;
  final double offsetY;
}

// ══ 주거 실거래 ════════════ 담당: 주거

/// 부동산 실거래 내역 한 건.
class HousingDeal {
  const HousingDeal({
    required this.id,
    required this.buildingName,
    required this.dong,
    required this.lotNumber,
    required this.dealDate,
    required this.priceLabel,
    required this.areaLabel,
    required this.floorLabel,
    required this.dealType,
  });

  final String id;
  final String buildingName;
  final String dong;
  final String lotNumber;
  final String dealDate;
  final String priceLabel;
  final String areaLabel;
  final String floorLabel;
  final String dealType;
}

// ══ 커뮤니티 ═══════════════ 담당: 커뮤니티

/// 커뮤니티 게시글.
class CommunityPost {
  const CommunityPost({
    required this.id,
    required this.author,
    required this.authorEmoji,
    required this.authorColor,
    required this.timeAgo,
    required this.title,
    required this.body,
    required this.hashtags,
    required this.likeCount,
    required this.commentCount,
    required this.category,
    this.thumbnailColors = const <Color>[],
  });

  final String id;
  final String author;
  final String authorEmoji;
  final Color authorColor;
  final String timeAgo;
  final String title;
  final String body;
  final List<String> hashtags;
  final int likeCount;
  final int commentCount;
  final String category;
  final List<Color> thumbnailColors;
}

// ══ 알림 ══════════════════ 담당: 홈

/// 알림 목록 항목.
class AppNotification {
  const AppNotification({
    required this.id,
    required this.title,
    required this.message,
    required this.timeAgo,
    required this.icon,
    required this.iconColor,
    required this.isUnread,
  });

  final String id;
  final String title;
  final String message;
  final String timeAgo;
  final IconData icon;
  final Color iconColor;
  final bool isUnread;
}
