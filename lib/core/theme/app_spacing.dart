/// 여백 · 모서리 둥글기 토큰. **공통 파일 — 값 추가·변경은 팀 합의 필요**
///
/// 화면 파일에 숫자를 직접 쓰는 대신 여기 상수를 쓴다.
/// `AppSpacing.` / `AppRadius.` 까지 타이핑하면 에디터가 쓸 수 있는 값을 목록으로 보여준다.
///
/// 여기 없는 값이 꼭 필요하면 **새 상수를 만들지 말고** 가장 가까운 값을 쓴다.
/// 정말 새 값이 필요하다고 판단되면 팀에 먼저 이야기한다.
library;

import 'package:flutter/widgets.dart';

/// 요소 사이 간격과 안쪽 여백(padding).
///
/// 짝수 2단위 스케일이다. 홀수(7, 13 등)는 쓰지 않는다.
class AppSpacing {
  AppSpacing._();

  // ── 기본 간격 스케일 ────────────────────────────────────────
  /// 2 — 아이콘과 글자가 거의 붙는 정도
  static const double gap2 = 2;

  /// 4 — 아주 좁은 간격 (뱃지 안쪽 등)
  static const double gap4 = 4;

  /// 6 — 좁은 간격 (해시태그 사이 등)
  static const double gap6 = 6;

  /// 8 — 좁은 간격의 기본값
  static const double gap8 = 8;

  /// 10 — 라벨과 값 사이
  static const double gap10 = 10;

  /// 12 — 카드 안 요소 사이의 기본값
  static const double gap12 = 12;

  /// 14 — 넉넉한 간격
  static const double gap14 = 14;

  /// 16 — 섹션 안 블록 사이의 기본값
  static const double gap16 = 16;

  /// 20 — 섹션과 섹션 사이
  static const double gap20 = 20;

  /// 24 — 큰 덩어리 사이
  static const double gap24 = 24;

  // ── 화면 단위 여백 ─────────────────────────────────────────
  /// 16 — 화면 좌우 여백. 모든 화면이 동일해야 한다.
  static const double screenH = 16;

  /// 16 — 화면 최상단 여백
  static const double screenTop = 16;

  /// 28 — 스크롤 화면 맨 아래 여유 공간 (하단 네비에 가리지 않도록)
  static const double screenBottom = 28;

  // ── 카드 안쪽 여백 ─────────────────────────────────────────
  /// 16 — 카드 안쪽 여백 기본값 (`AppCard` 기본값)
  static const double cardPad = 16;

  /// 14 — 좁은 카드·배너 안쪽 여백
  static const double cardPadTight = 14;

  /// 18 — 예산 히어로 카드처럼 넓은 여백
  static const double cardPadWide = 18;

  // ── 조합된 EdgeInsets 프리셋 ────────────────────────────────
  // 화면 본문 패딩은 **모든 화면이 같아야 한다.** 직접 조합하지 말고 이걸 쓴다.

  /// 스크롤 화면 본문의 표준 패딩. `AppScaffold` 가 자동으로 적용한다.
  ///
  /// `ListView.builder` 처럼 직접 스크롤 위젯을 만들 때는 이 값을 `padding` 에 넣는다.
  static const EdgeInsets screenPadding = EdgeInsets.fromLTRB(
    screenH,
    screenTop,
    screenH,
    screenBottom,
  );

  /// 좌우 여백만 필요할 때 (가로 스크롤 목록 등).
  static const EdgeInsets screenPaddingH =
      EdgeInsets.symmetric(horizontal: screenH);
}

/// 모서리 둥글기(radius).
///
/// 용도별로 정해져 있다. 새 화면에서도 같은 용도면 같은 값을 쓴다.
class AppRadius {
  AppRadius._();

  /// 8 — 작은 뱃지·썸네일
  static const double small = 8;

  /// 10 — 작은 아이콘 박스
  static const double icon = 10;

  /// 12 — 버튼 · 입력필드 · 카드 안쪽 패널
  static const double button = 12;

  /// 14 — 경고 배너 · 팁 카드
  static const double banner = 14;

  /// 16 — 카드 기본값 (`AppCard` 기본값)
  static const double card = 16;

  /// 18 — 예산 히어로 카드
  static const double hero = 18;

  /// 20 — 바텀시트 상단 모서리
  static const double sheet = 20;

  /// 999 — 완전 라운드 (칩 · 진행바 · 아바타)
  static const double chip = 999;
}

/// 컴포넌트 고정 높이.
///
/// `app_theme.dart` 가 전역 기본값으로 이미 적용하고 있으므로,
/// 화면에서 같은 높이를 다시 지정할 일은 거의 없다.
class AppSizes {
  AppSizes._();

  /// 52 — 화면 하단 주 버튼 높이
  static const double buttonHeight = 52;

  /// 44 — 카드 안에 들어가는 작은 버튼 높이
  static const double buttonHeightCompact = 44;

  /// 62 — 하단 네비게이션 높이 (SafeArea 제외)
  static const double bottomNavHeight = 62;
}
