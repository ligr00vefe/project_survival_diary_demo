import 'package:flutter/material.dart';

import '../../shared/widgets/app_bottom_nav.dart';
import '../community/community_page.dart';
import '../diary/expense_add_page.dart';
import '../home/home_page.dart';
import '../map/saving_map_page.dart';
import '../policy/policy_list_page.dart';

/// 하단 네비게이션 5탭을 담는 루트 셸.
///
/// 각 탭은 [IndexedStack]으로 유지되므로 탭을 옮겨도 스크롤/입력 상태가 보존된다.
/// 상세 화면은 루트 Navigator 위에 push 된다.
class RootShell extends StatefulWidget {
  const RootShell({super.key});

  /// 상세 화면 등 셸 바깥에서 탭을 전환하기 위한 전역 키.
  static final GlobalKey<RootShellState> shellKey = GlobalKey<RootShellState>();

  /// 루트까지 pop 한 뒤 [index] 탭으로 전환한다.
  static void goToTab(BuildContext context, int index) {
    Navigator.of(context).popUntil((Route<dynamic> route) => route.isFirst);
    shellKey.currentState?.setTab(index);
  }

  @override
  State<RootShell> createState() => RootShellState();
}

class RootShellState extends State<RootShell> {
  int _currentIndex = 0;

  void setTab(int index) {
    if (index == _currentIndex) return;
    setState(() => _currentIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: const <Widget>[
          HomePage(),
          ExpenseAddPage(),
          PolicyListPage(),
          SavingMapPage(),
          CommunityPage(),
        ],
      ),
      bottomNavigationBar: AppBottomNav(
        currentIndex: _currentIndex,
        onTap: setTab,
      ),
    );
  }
}
