import 'package:flutter/material.dart';

import '../../data/models.dart';
import '../../features/community/post_detail_page.dart';
import '../../features/community/post_write_page.dart';
import '../../features/diary/budget_setting_page.dart';
import '../../features/diary/detected_expense_page.dart';
import '../../features/diary/expense_stats_page.dart';
import '../../features/home/daily_summary_page.dart';
import '../../features/home/notification_page.dart';
import '../../features/map/housing_deal_page.dart';
import '../../features/map/housing_region_page.dart';
import '../../features/map/place_detail_page.dart';
import '../../features/policy/policy_detail_page.dart';
import '../../features/root/root_shell.dart';
import 'app_routes.dart';

/// 이름 기반 라우팅 테이블.
/// 인자가 필요한 화면은 `settings.arguments`로 모델 객체를 그대로 전달한다.
class AppRouter {
  AppRouter._();

  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    final Object? args = settings.arguments;

    return switch (settings.name) {
      AppRoutes.root => _page(RootShell(key: RootShell.shellKey), settings),
      AppRoutes.notification => _page(const NotificationPage(), settings),
      AppRoutes.dailySummary => _page(const DailySummaryPage(), settings),
      AppRoutes.budgetSetting => _page(const BudgetSettingPage(), settings),
      AppRoutes.expenseStats => _page(const ExpenseStatsPage(), settings),
      AppRoutes.detectedExpenses =>
        _page(const DetectedExpensePage(), settings),
      AppRoutes.policyDetail =>
        _page(PolicyDetailPage(policy: args! as Policy), settings),
      AppRoutes.placeDetail =>
        _page(PlaceDetailPage(place: args! as SavingPlace), settings),
      AppRoutes.housingRegion => _page(const HousingRegionPage(), settings),
      AppRoutes.housingDeal =>
        _page(HousingDealPage(region: args as String?), settings),
      AppRoutes.postDetail =>
        _page(PostDetailPage(post: args! as CommunityPost), settings),
      AppRoutes.postWrite => _page(const PostWritePage(), settings),
      _ => _page(const _UnknownRoutePage(), settings),
    };
  }

  static MaterialPageRoute<dynamic> _page(Widget child, RouteSettings settings) {
    return MaterialPageRoute<dynamic>(
      builder: (_) => child,
      settings: settings,
    );
  }
}

class _UnknownRoutePage extends StatelessWidget {
  const _UnknownRoutePage();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('준비 중인 화면입니다.')),
    );
  }
}
