import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

/// 한도 임박 / 한도 초과 경고 배너.
/// 흐름도의 "한도 임박", "한도 초과" 예외 상태를 담당한다.
enum LimitWarningLevel { near, over }

class LimitWarningBanner extends StatelessWidget {
  const LimitWarningBanner({
    super.key,
    required this.level,
  });

  final LimitWarningLevel level;

  @override
  Widget build(BuildContext context) {
    final bool isOver = level == LimitWarningLevel.over;
    final Color accent = isOver ? AppColors.danger : AppColors.warning;
    final Color background =
        isOver ? AppColors.dangerSoft : AppColors.warningSoft;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: accent.withValues(alpha: 0.28)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Icon(Icons.warning_amber_rounded, size: 20, color: accent),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  isOver ? '한도를 초과했어요' : '주의: 예산 한도에 거의 도달했어요',
                  style: AppTextStyles.caption.copyWith(
                    fontWeight: FontWeight.w700,
                    color: accent,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  isOver
                      ? '이번 주 지출이 설정한 한도를 넘었어요. 한도를 조정하거나 지출을 줄여보세요.'
                      : '남은 기간 동안 지출을 조절해보세요.',
                  style: AppTextStyles.captionTiny.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
