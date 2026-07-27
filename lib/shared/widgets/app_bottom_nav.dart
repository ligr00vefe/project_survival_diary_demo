import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';
import '../../features/root/root_shell.dart';

/// 하단 네비게이션 탭 정의. 인덱스는 [RootShell]의 페이지 순서와 1:1로 대응한다.
enum AppTab {
  home('홈', Icons.home_rounded, Icons.home_outlined),
  diary('일기', Icons.edit_note_rounded, Icons.edit_note_outlined),
  policy('정책', Icons.account_balance, Icons.account_balance_outlined),
  map('지도', Icons.place, Icons.place_outlined),
  community('커뮤니티', Icons.people_alt, Icons.people_alt_outlined);

  const AppTab(this.label, this.activeIcon, this.inactiveIcon);

  final String label;
  final IconData activeIcon;
  final IconData inactiveIcon;
}

/// 모든 1depth 화면 하단에 붙는 공통 네비게이션 바.
///
/// [onTap]을 주지 않으면 루트까지 pop 후 해당 탭으로 이동한다.
/// (상세 화면에서도 동일한 바를 그대로 재사용할 수 있게 하기 위함)
class AppBottomNav extends StatelessWidget {
  const AppBottomNav({
    super.key,
    required this.currentIndex,
    this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int>? onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: AppSizes.bottomNavHeight,
          child: Row(
            children: List<Widget>.generate(AppTab.values.length, (int index) {
              final AppTab tab = AppTab.values[index];
              final bool selected = index == currentIndex;

              return Expanded(
                child: InkWell(
                  onTap: () {
                    if (onTap != null) {
                      onTap!(index);
                    } else {
                      RootShell.goToTab(context, index);
                    }
                  },
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      Icon(
                        selected ? tab.activeIcon : tab.inactiveIcon,
                        size: 24,
                        color: selected
                            ? AppColors.primary
                            : AppColors.textTertiary,
                      ),
                      // 아이콘과 라벨 사이 광학적 여백. 스케일 밖 1회성 값.
                      const SizedBox(height: 3),
                      Text(
                        tab.label,
                        style: AppTextStyles.captionTiny.copyWith(
                          fontWeight:
                              selected ? FontWeight.w700 : FontWeight.w500,
                          color: selected
                              ? AppColors.primary
                              : AppColors.textTertiary,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
