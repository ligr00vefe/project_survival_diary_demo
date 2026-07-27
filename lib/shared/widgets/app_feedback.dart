import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';

/// 스낵바 공통 호출부. **`ScaffoldMessenger` 를 직접 쓰지 말고 이걸 쓴다.**
///
/// 화면마다 문구 톤과 스타일이 갈리는 걸 막기 위한 것이다.
///
/// ```dart
/// AppSnackBar.success(context, '저장되었습니다.');
/// ```
///
/// `Navigator.pop()` 뒤에 띄워야 하면 **pop 하기 전에** messenger 를 확보해야 한다.
/// 그 경우 [messengerOf] 로 먼저 잡아두고 [showOn] 을 쓴다.
///
/// ```dart
/// final ScaffoldMessengerState messenger = AppSnackBar.messengerOf(context);
/// Navigator.of(context).pop();
/// AppSnackBar.showOn(messenger, '게시글이 등록되었습니다.');
/// ```
class AppSnackBar {
  AppSnackBar._();

  /// 일반 안내.
  static void info(BuildContext context, String message,
      {String? actionLabel, VoidCallback? onAction}) {
    showOn(
      messengerOf(context),
      message,
      actionLabel: actionLabel,
      onAction: onAction,
    );
  }

  /// 작업 성공. 저장·등록·삭제 완료 등.
  static void success(BuildContext context, String message) {
    showOn(messengerOf(context), message, icon: Icons.check_circle_outline);
  }

  /// 실패·주의. 입력 오류는 스낵바 대신 **입력 필드 아래 인라인 문구**를 쓴다.
  static void warning(BuildContext context, String message) {
    showOn(
      messengerOf(context),
      message,
      icon: Icons.error_outline,
      iconColor: AppColors.warning,
    );
  }

  /// `Navigator.pop()` 전에 messenger 를 확보할 때 쓴다.
  static ScaffoldMessengerState messengerOf(BuildContext context) =>
      ScaffoldMessenger.of(context);

  /// 미리 확보해 둔 messenger 로 스낵바를 띄운다.
  static void showOn(
    ScaffoldMessengerState messenger,
    String message, {
    IconData? icon,
    Color iconColor = AppColors.primary,
    String? actionLabel,
    VoidCallback? onAction,
  }) {
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Row(
            children: <Widget>[
              if (icon != null) ...<Widget>[
                Icon(icon, size: 18, color: iconColor),
                const SizedBox(width: AppSpacing.gap8),
              ],
              Expanded(child: Text(message)),
            ],
          ),
          action: actionLabel == null
              ? null
              : SnackBarAction(
                  label: actionLabel,
                  textColor: AppColors.primary,
                  onPressed: onAction ?? () {},
                ),
        ),
      );
  }
}

/// 되돌릴 수 없는 동작(삭제·나가기 등) 전에 띄우는 확인 다이얼로그.
///
/// ```dart
/// final bool ok = await ConfirmDialog.show(
///   context,
///   title: '작성을 취소할까요?',
///   message: '입력한 내용은 저장되지 않아요.',
///   confirmLabel: '나가기',
///   destructive: true,
/// );
/// if (ok) ...
/// ```
class ConfirmDialog {
  ConfirmDialog._();

  /// 확인을 누르면 `true`, 취소하거나 바깥을 탭하면 `false`.
  static Future<bool> show(
    BuildContext context, {
    required String title,
    String? message,
    String confirmLabel = '확인',
    String cancelLabel = '취소',
    bool destructive = false,
  }) async {
    final bool? result = await showDialog<bool>(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          backgroundColor: AppColors.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.card),
          ),
          title: Text(title, style: AppTextStyles.sectionTitle),
          content: message == null
              ? null
              : Text(message, style: AppTextStyles.bodyMuted),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(
                cancelLabel,
                style: AppTextStyles.body.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ),
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: Text(
                confirmLabel,
                style: AppTextStyles.body.copyWith(
                  fontWeight: FontWeight.w700,
                  color: destructive ? AppColors.danger : AppColors.primary,
                ),
              ),
            ),
          ],
        );
      },
    );

    return result ?? false;
  }
}
