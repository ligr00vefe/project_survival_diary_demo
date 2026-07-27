import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';

/// 목록에서 값 하나를 고르는 공통 바텀시트.
/// 정책 필터, 지도 정렬, 지역 선택 등에서 재사용한다.
class OptionPickerSheet extends StatelessWidget {
  const OptionPickerSheet({
    super.key,
    required this.title,
    required this.options,
    required this.selected,
  });

  final String title;
  final List<String> options;
  final String selected;

  static Future<String?> show(
    BuildContext context, {
    required String title,
    required List<String> options,
    required String selected,
  }) {
    return showModalBottomSheet<String>(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius:
            BorderRadius.vertical(top: Radius.circular(AppRadius.sheet)),
      ),
      builder: (_) => OptionPickerSheet(
        title: title,
        options: options,
        selected: selected,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const SizedBox(height: AppSpacing.gap12),
          Center(
            child: Container(
              width: 38,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.border,
                borderRadius: BorderRadius.circular(AppRadius.chip),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(AppSpacing.gap20,
                AppSpacing.gap16, AppSpacing.gap20, AppSpacing.gap8),
            child: Text(title, style: AppTextStyles.sectionTitle),
          ),
          ...options.map((String option) {
            final bool isSelected = option == selected;
            return ListTile(
              onTap: () => Navigator.of(context).pop(option),
              title: Text(
                option,
                style: AppTextStyles.body.copyWith(
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                  color: isSelected ? AppColors.primary : AppColors.textPrimary,
                ),
              ),
              trailing: isSelected
                  ? const Icon(Icons.check, size: 18, color: AppColors.primary)
                  : null,
            );
          }),
          const SizedBox(height: AppSpacing.gap8),
        ],
      ),
    );
  }
}
