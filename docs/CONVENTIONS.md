# 화면 작성 규약

화면이 늘어나도 **모든 화면이 같은 모양·같은 구조**를 유지하기 위한 약속이다.
누가 만들었는지 몰라도 코드를 읽을 수 있어야 한다.

- 파일 소유권과 디자인 토큰 목록 → [OWNERSHIP.md](OWNERSHIP.md)
- 이 문서는 **화면을 어떻게 짜는지**에 집중한다.

---

## 0. 새 화면 만들 때 체크리스트

```
□ AppRoutes 의 내 구역에 라우트 상수 추가
□ features/<내기능>/<내기능>_routes.dart 의 resolve() 에 연결
□ 페이지 파일 생성 — Scaffold 가 아니라 AppScaffold 사용
□ 숫자 대신 AppSpacing / AppRadius, 색은 AppColors, 글자는 AppTextStyles
□ 목록 화면이면 빈 상태(EmptyStateView) 처리
□ 저장·등록 후 피드백은 AppSnackBar
□ flutter analyze 무경고 · flutter test 통과
```

---

## 1. 페이지 골격 — `AppScaffold`

**`Scaffold` 를 직접 쓰지 않는다.** 화면 좌우 여백·상하 여백·AppBar 스타일이 화면마다
달라지는 걸 막기 위한 것이다. (실제로 도입 전 16개 화면의 상단 여백이 12/14/16 세 가지로 갈려 있었다)

화면은 아래 3가지 유형 중 하나다.

### 유형 A — 스크롤형 (가장 흔함)

내용이 길어지면 스크롤되는 일반 화면. 패딩과 스크롤을 `AppScaffold` 가 알아서 한다.

```dart
return AppScaffold(
  title: '지출 통계',
  body: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: <Widget>[
      const SectionHeader(title: '카테고리별'),
      const SizedBox(height: AppSpacing.gap12),
      // ...
    ],
  ),
);
```

### 유형 B — 목록형

항목이 많아 `ListView.builder` 가 필요한 화면. 스크롤을 직접 관리하므로 두 플래그를 끈다.
**패딩은 직접 조합하지 말고 `AppSpacing.screenPadding` 을 쓴다.**

```dart
return AppScaffold(
  title: '알림',
  scrollable: false,
  padded: false,
  body: items.isEmpty
      ? const EmptyStateView(message: '도착한 알림이 없어요')
      : ListView.builder(
          padding: AppSpacing.screenPadding,
          itemCount: items.length,
          itemBuilder: (BuildContext context, int index) =>
              _NotificationTile(item: items[index]),
        ),
);
```

> 실제 구현 예시: [notification_page.dart](../lib/features/home/notification_page.dart)

### 유형 C — 하단 고정 버튼형

주 액션 버튼이 화면 맨 아래 붙어 있는 화면(설정·작성 등). `bottomBar` 에 넣으면
SafeArea 와 좌우 여백이 자동 적용된다.

```dart
return AppScaffold(
  title: '사용 가능 금액 설정',
  body: Column(children: <Widget>[/* ... */]),
  bottomBar: FilledButton(
    onPressed: _save,
    child: const Text('저장하기'),
  ),
);
```

### 옵션 정리

| 파라미터 | 기본값 | 언제 바꾸나 |
|---|---|---|
| `title` | — | `null` 이면 AppBar를 그리지 않는다 |
| `scrollable` | `true` | 자체 스크롤 위젯(ListView 등)을 body에 넣을 때 `false` |
| `padded` | `true` | 패딩을 body가 직접 관리할 때 `false` |
| `bottomBar` | `null` | 하단 고정 버튼 |
| `bottomNavIndex` | `null` | 하단 네비를 보여줄 때 (탭 최상위 화면) |
| `backgroundColor` | `AppColors.scaffold` | 입력 위주 화면은 `AppColors.surface` |
| `showBackButton` | `true` | 탭 최상위 화면은 `false` |

---

## 2. 네이밍

| 대상 | 규칙 | 예 |
|---|---|---|
| 페이지 파일 | `<기능>_<역할>_page.dart` | `policy_detail_page.dart` |
| 페이지 클래스 | 파일명의 PascalCase | `PolicyDetailPage` |
| 기능 전용 위젯 파일 | `<대상>_<형태>.dart` | `policy_card.dart` |
| 라우트 상수 | 화면을 나타내는 camelCase | `policyDetail` |
| 라우트 경로 | kebab-case, 앞에 `/` | `'/policy-detail'` |
| 화면 내부 전용 위젯 | `_` 접두사 (private) | `_NotificationTile` |
| 콜백 파라미터 | `on` + 동사 | `onTap`, `onRetry`, `onChanged` |
| 불리언 | `is` / `has` / `show` 접두사 | `isUnread`, `showBackButton` |

**한국어/영어 구분**: UI에 보이는 문자열과 주석은 한국어, 코드 식별자는 영어.

---

## 3. 화면의 4가지 상태

목록·상세 화면은 반드시 아래 4가지를 고려한다. 지금은 목업이라 대부분 "정상"만 있지만,
**API가 붙으면 나머지 3개가 전부 필요해진다.** 미리 자리를 잡아두면 그때 화면을 갈아엎지 않아도 된다.

| 상태 | 위젯 | 판단 기준 |
|---|---|---|
| 정상 | 화면 본문 | 데이터 있음 |
| 로딩 | `LoadingView` | 요청 진행 중 |
| 빈 | `EmptyStateView` | 요청 성공 + 결과 0건 |
| 오류 | `ErrorStateView` | 요청 실패 → **재시도 버튼 필수** |

**빈 상태와 오류 상태를 헷갈리지 말 것.** 결과가 0건인 건 오류가 아니다.
재시도해도 결과가 같으면 빈 상태, 재시도하면 달라질 수 있으면 오류 상태다.

API 연동 후의 표준 형태는 이렇게 된다.

```dart
Widget _buildBody() {
  if (isLoading) return const LoadingView();
  if (error != null) return ErrorStateView(onRetry: _load);
  if (items.isEmpty) return const EmptyStateView(message: '결과가 없어요');
  return ListView.builder(/* ... */);
}
```

지금 단계에서는 **빈 상태만** 처리하면 된다. 로딩·오류는 API 이슈 담당자가 채운다.

---

## 4. 위젯을 언제 쪼개나

한 파일이 길어지면 읽기 어려워진다. 아래 기준으로 판단한다.

| 상황 | 어디에 두나 |
|---|---|
| 이 화면에서만 쓰고, 짧다 | 같은 파일 안에 `_` private 위젯 |
| 이 화면에서만 쓰는데, 50줄 이상이다 | `features/<기능>/widgets/` 로 분리 |
| 같은 기능의 화면 2개 이상이 쓴다 | `features/<기능>/widgets/` |
| **다른 기능도 쓴다** | `shared/widgets/` — **팀 합의 필요** |

**대략적인 기준**: 페이지 파일이 250줄을 넘으면 쪼갤 때가 된 것이다.

`shared/widgets/` 로 올리는 건 되돌리기 어렵다. 정말 2개 이상 기능이 쓰는 게 확인된 뒤에 올린다.
"나중에 쓸 것 같아서" 미리 올리지 않는다.

---

## 5. 화면 간 값 전달

라우트 인자는 `settings.arguments` 로 **모델 객체를 그대로** 넘긴다.
캐스팅은 각 기능의 등록표(`<기능>_routes.dart`)에서 한다. 페이지는 타입이 확정된 값만 받는다.

```dart
// 보내는 쪽
Navigator.of(context).pushNamed(AppRoutes.policyDetail, arguments: policy);

// 받는 쪽 — policy_routes.dart
AppRoutes.policyDetail => PolicyDetailPage(policy: args! as Policy),
```

**페이지 생성자에서 `Object?` 를 받아 캐스팅하지 않는다.** 등록표가 그 역할을 한다.

값을 돌려받아야 하면 `pop` 에 실어 보낸다.

```dart
final String? picked = await OptionPickerSheet.show(context, /* ... */);
if (picked == null) return;   // 취소
```

---

## 6. 사용자 피드백

| 상황 | 방법 |
|---|---|
| 저장·등록·삭제 완료 | `AppSnackBar.success(context, '저장되었습니다.')` |
| 일반 안내 | `AppSnackBar.info(context, '...')` |
| 실행취소가 필요한 동작 | `AppSnackBar.info(context, '...', actionLabel: '실행취소', onAction: ...)` |
| 되돌릴 수 없는 동작 직전 | `ConfirmDialog.show(context, title: '...', destructive: true)` |
| **입력값 오류** | 스낵바 금지. **입력 필드 바로 아래 인라인 문구** |

`ScaffoldMessenger` 를 직접 호출하지 않는다. 문구 톤과 아이콘이 화면마다 갈린다.

`Navigator.pop()` 후에 스낵바를 띄워야 하면 pop 전에 messenger를 확보한다.
(pop 후에는 그 화면의 `context` 가 죽어 있다)

```dart
final ScaffoldMessengerState messenger = AppSnackBar.messengerOf(context);
Navigator.of(context).pop();
AppSnackBar.showOn(messenger, '게시글이 등록되었습니다.');
```

### 입력 검증

검증 함수는 **첫 번째 오류 메시지 하나만** 돌려준다. 한 번에 여러 개를 띄우지 않는다.

```dart
String? _validate() {
  if (_category == null) return '카테고리를 선택해주세요.';
  if (_titleController.text.trim().isEmpty) return '제목을 입력해주세요.';
  return null;
}
```

사용자가 다시 입력하기 시작하면 오류 문구를 지운다.
현재 구현 예시: [post_write_page.dart](../lib/features/community/post_write_page.dart)

---

## 7. 공통 위젯 카탈로그

새로 만들기 전에 여기 있는지 먼저 확인한다.

| 위젯 | 파일 | 용도 |
|---|---|---|
| `AppScaffold` | `app_scaffold.dart` | 모든 화면의 골격 |
| `AppCard` | `app_card.dart` | 흰 배경 라운드 카드 |
| `SectionHeader` | `section_header.dart` | 섹션 제목 + 더보기 |
| `PillChip` | `pill_chip.dart` | 선택 가능한 알약형 칩 |
| `LabeledFilterChip` | `pill_chip.dart` | "라벨 + 선택값" 필터 칩 |
| `SortToggle` | `pill_chip.dart` | 정렬 기준 토글 |
| `OptionPickerSheet` | `option_picker_sheet.dart` | 목록에서 하나 고르는 바텀시트 |
| `EmptyStateView` | `empty_state_view.dart` | 결과 0건 |
| `LoadingView` | `loading_view.dart` | 로딩 중 |
| `ErrorStateView` | `error_state_view.dart` | 조회 실패 + 재시도 |
| `AppSnackBar` | `app_feedback.dart` | 스낵바 3종 |
| `ConfirmDialog` | `app_feedback.dart` | 확인/취소 다이얼로그 |
| `AppBottomNav` | `app_bottom_nav.dart` | 하단 네비게이션 |
| `PigMascot` | `pig_mascot.dart` | 돼지 마스코트 (에셋 교체 예정) |

---

## 8. 테스트

지금은 화면이 뜨는지 정도만 확인한다. 과하게 쓰지 않는다.

| 대상 | 쓰나 |
|---|---|
| `shared/widgets/` 공통 위젯 | **쓴다.** 전 화면이 의존하므로 깨지면 파급이 크다 |
| 화면의 분기 로직 (필터·정렬·검증) | 쓴다 |
| 단순 레이아웃 | 안 쓴다. 유지보수 비용만 늘어난다 |

공통 위젯 테스트는 [test/shared_widgets_test.dart](../test/shared_widgets_test.dart) 에 모아둔다.
기능별 테스트가 필요해지면 `test/features/<기능>_test.dart` 로 만든다.

---

## 9. 아직 없는 것 — 나중에 들어올 자리

**지금 단계에서 임의로 도입하지 않는다.** 해당 이슈 담당자가 진행한다.
다만 나중에 어디로 들어올지 미리 합의해 두면, 그때 화면을 다시 짜지 않아도 된다.

| 들어올 것 | 자리 | 지금 해둘 것 |
|---|---|---|
| API 통신 | `data/mock/mock_<기능>.dart` → Repository 구현체로 교체 | 화면이 `MockXxx` 를 **직접** 참조하게 두기. 중간 계층을 미리 만들지 말 것 |
| 상태관리 | 페이지의 `StatefulWidget` state → 별도 계층 | 화면 상태를 페이지 안에 모아두기. 위젯 여기저기 흩지 말 것 |
| 로딩·오류 처리 | `_buildBody()` 의 분기 (3절) | 목록 화면은 빈 상태 분기라도 만들어 두기 |
| 모델 직렬화 | `models.dart` 에 `fromJson`/`toJson` | 모델을 불변(`final` + `const` 생성자)으로 유지 |

**지금 지켜야 할 핵심 하나** — 화면은 **데이터를 어디서 가져오는지 몰라야 한다.**
`MockPolicy.policies` 를 읽는 코드가 페이지 `build()` 한곳에 모여 있으면,
나중에 그 한 줄만 Repository 호출로 바꾸면 된다. 위젯 트리 깊숙한 곳에서 mock을 참조하면
그때 전부 찾아 고쳐야 한다.

```dart
// ✅ 페이지 최상단에서 한 번만 읽는다
final List<Policy> policies = MockPolicy.policies;

// ❌ 하위 위젯이 직접 mock을 참조
class _PolicyTile extends StatelessWidget {
  Widget build(...) => Text(MockPolicy.policies[index].title);
}
```
