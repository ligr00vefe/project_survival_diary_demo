import 'package:flutter_test/flutter_test.dart';

import 'package:project_survival_diary/app.dart';

void main() {
  testWidgets('앱이 홈 대시보드로 진입한다', (WidgetTester tester) async {
    await tester.pumpWidget(const SurvivalDiaryApp());
    await tester.pumpAndSettle();

    // 홈 인사말과 하단 네비게이션 5탭이 보이는지 확인
    expect(find.textContaining('생존러'), findsWidgets);
    expect(find.text('홈'), findsOneWidget);
    expect(find.text('일기'), findsOneWidget);
    expect(find.text('정책'), findsOneWidget);
    expect(find.text('지도'), findsOneWidget);
    expect(find.text('커뮤니티'), findsOneWidget);
  });

  testWidgets('하단 네비게이션으로 정책 탭으로 이동한다', (WidgetTester tester) async {
    await tester.pumpWidget(const SurvivalDiaryApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('정책'));
    await tester.pumpAndSettle();

    expect(find.text('정책 추천'), findsOneWidget);
  });
}
