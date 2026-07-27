import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';

/// 조회 실패 · 네트워크 오류 등 **복구 가능한 오류** 공통 뷰.
///
/// [EmptyStateView] 와 짝을 이룬다. 둘의 차이는 이렇다.
/// - 빈 상태: 요청은 성공했는데 결과가 0건 → 재시도해도 똑같다
/// - 오류 상태: 요청 자체가 실패 → **재시도 버튼이 있어야 한다**
///
/// ```dart
/// if (error != null) {
///   return ErrorStateView(onRetry: _load);
/// }
/// ```
class ErrorStateView extends StatelessWidget {
  const ErrorStateView({
    super.key,
    this.message = '정보를 불러오지 못했어요',
    this.description = '잠시 후 다시 시도해주세요.',
    this.onRetry,
  });

  final String message;
  final String? description;

  /// 재시도 콜백. `null` 이면 버튼을 숨긴다.
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 48,
        horizontal: AppSpacing.gap24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Container(
            width: 60,
            height: 60,
            decoration: const BoxDecoration(
              color: AppColors.dangerSoft,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.cloud_off_outlined,
              color: AppColors.danger,
              size: 28,
            ),
          ),
          const SizedBox(height: AppSpacing.gap14),
          Text(
            message,
            textAlign: TextAlign.center,
            style: AppTextStyles.body.copyWith(color: AppColors.textSecondary),
          ),
          if (description != null) ...<Widget>[
            const SizedBox(height: AppSpacing.gap6),
            Text(
              description!,
              textAlign: TextAlign.center,
              style: AppTextStyles.caption,
            ),
          ],
          if (onRetry != null) ...<Widget>[
            const SizedBox(height: AppSpacing.gap16),
            OutlinedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh, size: 18),
              label: const Text('다시 시도'),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.primary,
                side: const BorderSide(color: AppColors.border),
                minimumSize: const Size(0, AppSizes.buttonHeightCompact),
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.gap20,
                ),
                shape: const StadiumBorder(),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
