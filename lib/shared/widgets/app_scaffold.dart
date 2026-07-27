import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import 'app_bottom_nav.dart';

/// 모든 화면의 공통 골격. **새 화면은 `Scaffold` 대신 이걸 쓴다.**
///
/// `Scaffold` + `AppBar` + 화면 패딩 + 스크롤을 한 번에 처리해서,
/// 화면마다 여백이 달라지는 일을 막는다.
///
/// ```dart
/// return AppScaffold(
///   title: '알림',
///   body: Column(children: <Widget>[...]),
/// );
/// ```
///
/// 목록 화면처럼 `ListView.builder` 가 필요하면 스크롤을 직접 관리한다.
/// 이때 패딩은 반드시 [AppSpacing.screenPadding] 을 쓴다.
///
/// ```dart
/// return AppScaffold(
///   title: '알림',
///   scrollable: false,
///   padded: false,
///   body: ListView.builder(
///     padding: AppSpacing.screenPadding,
///     itemCount: items.length,
///     itemBuilder: (BuildContext context, int index) => ...,
///   ),
/// );
/// ```
class AppScaffold extends StatelessWidget {
  const AppScaffold({
    super.key,
    required this.body,
    this.title,
    this.actions,
    this.scrollable = true,
    this.padded = true,
    this.bottomBar,
    this.bottomNavIndex,
    this.backgroundColor = AppColors.scaffold,
    this.showBackButton = true,
  });

  /// 화면 본문.
  final Widget body;

  /// AppBar 제목. `null` 이면 AppBar 자체를 그리지 않는다.
  final String? title;

  /// AppBar 우측 액션 버튼들.
  final List<Widget>? actions;

  /// 본문을 세로 스크롤로 감쌀지 여부.
  /// `ListView` 등 자체 스크롤 위젯을 본문으로 넘길 때는 `false`.
  final bool scrollable;

  /// 본문에 화면 표준 패딩([AppSpacing.screenPadding])을 적용할지 여부.
  final bool padded;

  /// 화면 하단에 고정되는 영역 (주 액션 버튼 등).
  /// SafeArea 와 좌우 패딩이 자동 적용된다.
  final Widget? bottomBar;

  /// 값을 주면 하단 네비게이션을 표시한다. `AppTab` 인덱스와 대응.
  final int? bottomNavIndex;

  /// 기본은 [AppColors.scaffold]. 입력 위주 화면은 [AppColors.surface] 를 쓴다.
  final Color backgroundColor;

  /// 뒤로가기 버튼 표시 여부. 탭 최상위 화면에서는 `false`.
  final bool showBackButton;

  @override
  Widget build(BuildContext context) {
    Widget content = body;

    if (scrollable) {
      content = SingleChildScrollView(
        padding: padded ? AppSpacing.screenPadding : EdgeInsets.zero,
        child: content,
      );
    } else if (padded) {
      content = Padding(
        padding: AppSpacing.screenPadding,
        child: content,
      );
    }

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: title == null
          ? null
          : AppBar(
              title: Text(title!),
              actions: actions,
              automaticallyImplyLeading: showBackButton,
            ),
      body: content,
      bottomNavigationBar: _buildBottom(),
    );
  }

  Widget? _buildBottom() {
    final Widget? nav = bottomNavIndex == null
        ? null
        : AppBottomNav(currentIndex: bottomNavIndex!);

    if (bottomBar == null) return nav;

    final Widget bar = SafeArea(
      top: false,
      bottom: nav == null,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.screenH,
          AppSpacing.gap12,
          AppSpacing.screenH,
          AppSpacing.gap12,
        ),
        child: bottomBar,
      ),
    );

    if (nav == null) return bar;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[bar, nav],
    );
  }
}
