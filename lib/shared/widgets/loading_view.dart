import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';

/// 데이터를 불러오는 중임을 알리는 공통 뷰.
///
/// 지금은 목업이라 쓰이는 곳이 없지만, API 연동 시 모든 목록 화면이 쓰게 된다.
/// **화면마다 다른 로딩 UI를 만들지 말고 이걸 쓴다.**
///
/// ```dart
/// if (isLoading) return const LoadingView();
/// ```
class LoadingView extends StatelessWidget {
  const LoadingView({super.key, this.message});

  /// 로딩 문구. 3초 이상 걸릴 수 있는 작업에만 넣는다.
  final String? message;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 48),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          const SizedBox(
            width: 28,
            height: 28,
            child: CircularProgressIndicator(
              strokeWidth: 2.5,
              color: AppColors.primary,
            ),
          ),
          if (message != null) ...<Widget>[
            const SizedBox(height: AppSpacing.gap14),
            Text(
              message!,
              textAlign: TextAlign.center,
              style: AppTextStyles.caption,
            ),
          ],
        ],
      ),
    );
  }
}
