import 'package:flutter/material.dart';

import '../../core/router/app_routes.dart';
import '../../data/models.dart';
import 'place_detail_page.dart';

/// 절약 지도 기능의 화면 등록표. **담당: 지도**
///
/// 지도 화면을 새로 추가할 때는 이 파일에만 한 줄 추가하면 된다.
/// 주거 실거래 화면은 담당자가 달라 `housing_routes.dart` 로 분리되어 있다.
/// (라우트 이름 상수는 `core/router/app_routes.dart` 의 "절약 지도" 구역에 먼저 등록)
class MapRoutes {
  MapRoutes._();

  /// 이 기능이 담당하는 라우트면 화면 위젯을, 아니면 `null` 을 반환한다.
  static Widget? resolve(RouteSettings settings) {
    final Object? args = settings.arguments;

    return switch (settings.name) {
      AppRoutes.placeDetail => PlaceDetailPage(place: args! as SavingPlace),
      _ => null,
    };
  }
}
