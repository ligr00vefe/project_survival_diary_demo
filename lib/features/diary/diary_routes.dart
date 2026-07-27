import 'package:flutter/material.dart';

import '../../core/router/app_routes.dart';
import 'budget_setting_page.dart';
import 'detected_expense_page.dart';
import 'expense_stats_page.dart';

/// 절약 일기 기능의 화면 등록표. **담당: 일기**
///
/// 일기 화면을 새로 추가할 때는 이 파일에만 한 줄 추가하면 된다.
/// (라우트 이름 상수는 `core/router/app_routes.dart` 의 "절약 일기" 구역에 먼저 등록)
class DiaryRoutes {
  DiaryRoutes._();

  /// 이 기능이 담당하는 라우트면 화면 위젯을, 아니면 `null` 을 반환한다.
  static Widget? resolve(RouteSettings settings) {
    return switch (settings.name) {
      AppRoutes.budgetSetting => const BudgetSettingPage(),
      AppRoutes.expenseStats => const ExpenseStatsPage(),
      AppRoutes.detectedExpenses => const DetectedExpensePage(),
      _ => null,
    };
  }
}
