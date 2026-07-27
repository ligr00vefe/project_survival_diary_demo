import 'package:flutter/material.dart';

import '../../core/router/app_routes.dart';
import '../../data/models.dart';
import 'post_detail_page.dart';
import 'post_write_page.dart';

/// 커뮤니티 기능의 화면 등록표. **담당: 커뮤니티**
///
/// 커뮤니티 화면을 새로 추가할 때는 이 파일에만 한 줄 추가하면 된다.
/// (라우트 이름 상수는 `core/router/app_routes.dart` 의 "커뮤니티" 구역에 먼저 등록)
class CommunityRoutes {
  CommunityRoutes._();

  /// 이 기능이 담당하는 라우트면 화면 위젯을, 아니면 `null` 을 반환한다.
  static Widget? resolve(RouteSettings settings) {
    final Object? args = settings.arguments;

    return switch (settings.name) {
      AppRoutes.postDetail => PostDetailPage(post: args! as CommunityPost),
      AppRoutes.postWrite => const PostWritePage(),
      _ => null,
    };
  }
}
