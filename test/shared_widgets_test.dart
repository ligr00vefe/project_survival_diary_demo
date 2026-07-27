import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:project_survival_diary/core/theme/app_theme.dart';
import 'package:project_survival_diary/shared/widgets/app_feedback.dart';
import 'package:project_survival_diary/shared/widgets/app_scaffold.dart';
import 'package:project_survival_diary/shared/widgets/error_state_view.dart';
import 'package:project_survival_diary/shared/widgets/loading_view.dart';

/// 공통 위젯 계약 테스트.
/// 신규 화면이 전부 의존하는 부품이라, 동작이 깨지면 여기서 먼저 잡는다.
void main() {
  Widget wrap(Widget child) => MaterialApp(
        theme: AppTheme.light,
        home: child,
      );

  group('AppScaffold', () {
    testWidgets('제목을 AppBar에 표시한다', (WidgetTester tester) async {
      await tester.pumpWidget(
        wrap(const AppScaffold(title: '알림', body: Text('본문'))),
      );

      expect(find.text('알림'), findsOneWidget);
      expect(find.text('본문'), findsOneWidget);
    });

    testWidgets('title이 없으면 AppBar를 그리지 않는다', (WidgetTester tester) async {
      await tester.pumpWidget(wrap(const AppScaffold(body: Text('본문'))));

      expect(find.byType(AppBar), findsNothing);
    });

    testWidgets('scrollable이 기본값이면 본문이 스크롤된다', (WidgetTester tester) async {
      await tester.pumpWidget(
        wrap(const AppScaffold(title: '제목', body: Text('본문'))),
      );

      expect(find.byType(SingleChildScrollView), findsOneWidget);
    });

    testWidgets('scrollable: false면 스크롤을 감싸지 않는다', (WidgetTester tester) async {
      await tester.pumpWidget(
        wrap(
          const AppScaffold(
            title: '제목',
            scrollable: false,
            padded: false,
            body: Text('본문'),
          ),
        ),
      );

      expect(find.byType(SingleChildScrollView), findsNothing);
    });

    testWidgets('bottomBar를 하단에 배치한다', (WidgetTester tester) async {
      await tester.pumpWidget(
        wrap(
          const AppScaffold(
            title: '제목',
            body: Text('본문'),
            bottomBar: Text('하단버튼'),
          ),
        ),
      );

      expect(find.text('하단버튼'), findsOneWidget);
    });
  });

  group('상태 뷰', () {
    testWidgets('LoadingView는 인디케이터를 표시한다', (WidgetTester tester) async {
      await tester.pumpWidget(wrap(const Scaffold(body: LoadingView())));

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('ErrorStateView는 onRetry가 있을 때만 재시도 버튼을 낸다',
        (WidgetTester tester) async {
      await tester.pumpWidget(wrap(const Scaffold(body: ErrorStateView())));
      expect(find.text('다시 시도'), findsNothing);

      int retried = 0;
      await tester.pumpWidget(
        wrap(Scaffold(body: ErrorStateView(onRetry: () => retried++))),
      );

      expect(find.text('다시 시도'), findsOneWidget);
      await tester.tap(find.text('다시 시도'));
      expect(retried, 1);
    });
  });

  group('ConfirmDialog', () {
    testWidgets('확인을 누르면 true, 취소를 누르면 false를 돌려준다',
        (WidgetTester tester) async {
      late bool result;

      Widget host(String tapLabel) => wrap(
            Scaffold(
              body: Builder(
                builder: (BuildContext context) => TextButton(
                  onPressed: () async {
                    result = await ConfirmDialog.show(
                      context,
                      title: '삭제할까요?',
                      confirmLabel: '삭제',
                    );
                  },
                  child: Text(tapLabel),
                ),
              ),
            ),
          );

      await tester.pumpWidget(host('열기'));
      await tester.tap(find.text('열기'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('삭제'));
      await tester.pumpAndSettle();
      expect(result, isTrue);

      await tester.tap(find.text('열기'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('취소'));
      await tester.pumpAndSettle();
      expect(result, isFalse);
    });
  });

  group('AppSnackBar', () {
    testWidgets('success는 메시지를 스낵바로 띄운다', (WidgetTester tester) async {
      await tester.pumpWidget(
        wrap(
          Scaffold(
            body: Builder(
              builder: (BuildContext context) => TextButton(
                onPressed: () => AppSnackBar.success(context, '저장되었습니다.'),
                child: const Text('저장'),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('저장'));
      await tester.pump();

      expect(find.text('저장되었습니다.'), findsOneWidget);
    });
  });
}
