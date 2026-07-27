import 'package:flutter/material.dart';

import '../../features/community/community_routes.dart';
import '../../features/diary/diary_routes.dart';
import '../../features/home/home_routes.dart';
import '../../features/map/housing_routes.dart';
import '../../features/map/map_routes.dart';
import '../../features/policy/policy_routes.dart';
import '../../features/root/root_shell.dart';
import 'app_routes.dart';

/// 이름 기반 라우팅 진입점. **공통 파일 — 수정하려면 팀 합의 필요**
///
/// 각 기능의 화면 등록표는 `features/<기능>/<기능>_routes.dart` 에 있다.
/// **화면을 추가할 때 이 파일을 고칠 일은 없다.** 자기 기능의 `*_routes.dart` 만 수정한다.
/// 이 파일이 바뀌는 경우는 기능(담당 구역) 자체가 새로 생길 때뿐이다.
class AppRouter {
  AppRouter._();

  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    if (settings.name == AppRoutes.root) {
      return _page(RootShell(key: RootShell.shellKey), settings);
    }

    // 기능별 등록표를 차례로 조회한다. 자기 라우트가 아니면 null 을 돌려주므로
    // 먼저 매칭되는 기능의 화면이 선택된다.
    final Widget? child = HomeRoutes.resolve(settings) ??
        DiaryRoutes.resolve(settings) ??
        PolicyRoutes.resolve(settings) ??
        MapRoutes.resolve(settings) ??
        HousingRoutes.resolve(settings) ??
        CommunityRoutes.resolve(settings);

    return _page(child ?? const _UnknownRoutePage(), settings);
  }

  static MaterialPageRoute<dynamic> _page(
      Widget child, RouteSettings settings) {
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
