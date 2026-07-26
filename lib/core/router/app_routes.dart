/// 앱 전역 라우트 이름 상수.
/// 화면을 추가할 때 여기에 상수를 먼저 등록한 뒤 [AppRouter]에 연결한다.
class AppRoutes {
  AppRoutes._();

  /// 하단 네비게이션 셸 (홈/일기/정책/지도/커뮤니티)
  static const String root = '/';

  // 홈
  static const String notification = '/notification';
  static const String dailySummary = '/daily-summary';

  // 절약 일기
  static const String budgetSetting = '/budget-setting';
  static const String expenseStats = '/expense-stats';
  static const String detectedExpenses = '/detected-expenses';

  // 청년 정책
  static const String policyDetail = '/policy-detail';

  // 절약 지도 / 주거 실거래
  static const String placeDetail = '/place-detail';
  static const String housingRegion = '/housing-region';
  static const String housingDeal = '/housing-deal';

  // 커뮤니티
  static const String postDetail = '/post-detail';
  static const String postWrite = '/post-write';
}
