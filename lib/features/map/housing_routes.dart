import 'package:flutter/material.dart';

import '../../core/router/app_routes.dart';
import 'housing_deal_page.dart';
import 'housing_region_page.dart';

/// 주거 실거래 기능의 화면 등록표. **담당: 주거**
///
/// 화면 파일은 `features/map/` 안에 있지만 담당자가 지도와 다르므로
/// 등록표를 별도 파일로 분리했다. 주거 화면 추가는 이 파일에만 한 줄 추가한다.
/// (라우트 이름 상수는 `core/router/app_routes.dart` 의 "주거 실거래" 구역에 먼저 등록)
class HousingRoutes {
  HousingRoutes._();

  /// 이 기능이 담당하는 라우트면 화면 위젯을, 아니면 `null` 을 반환한다.
  static Widget? resolve(RouteSettings settings) {
    final Object? args = settings.arguments;

    return switch (settings.name) {
      AppRoutes.housingRegion => const HousingRegionPage(),
      AppRoutes.housingDeal => HousingDealPage(region: args as String?),
      _ => null,
    };
  }
}
