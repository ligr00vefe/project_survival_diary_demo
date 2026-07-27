/// 앱 전역 라우트 이름 상수. **공통 파일 — 자기 담당 구역에만 추가**
///
/// 화면 추가 순서:
///   1. 아래에서 **자기 담당 구역**을 찾아 상수를 한 줄 추가한다.
///      (파일 맨 아래에 붙이지 말 것. 구역을 지켜야 git 충돌이 나지 않는다)
///   2. `features/<기능>/<기능>_routes.dart` 의 `resolve()` 에 화면을 연결한다.
///   3. 페이지 파일을 만든다.
///
/// `core/router/app_router.dart` 는 고칠 필요가 없다.
class AppRoutes {
  AppRoutes._();

  /// 하단 네비게이션 셸 (홈/일기/정책/지도/커뮤니티) — 공통
  static const String root = '/';

  // ── 홈 ────────────────────── 담당: 홈 · home_routes.dart
  static const String notification = '/notification';
  static const String dailySummary = '/daily-summary';

  // ── 절약 일기 ──────────────── 담당: 일기 · diary_routes.dart
  static const String budgetSetting = '/budget-setting';
  static const String expenseStats = '/expense-stats';
  static const String detectedExpenses = '/detected-expenses';

  // ── 청년 정책 ──────────────── 담당: 정책 · policy_routes.dart
  static const String policyDetail = '/policy-detail';

  // ── 절약 지도 ──────────────── 담당: 지도 · map_routes.dart
  static const String placeDetail = '/place-detail';

  // ── 주거 실거래 ────────────── 담당: 주거 · housing_routes.dart
  static const String housingRegion = '/housing-region';
  static const String housingDeal = '/housing-deal';

  // ── 커뮤니티 ───────────────── 담당: 커뮤니티 · community_routes.dart
  static const String postDetail = '/post-detail';
  static const String postWrite = '/post-write';
}
