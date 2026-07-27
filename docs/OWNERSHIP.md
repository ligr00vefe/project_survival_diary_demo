# 작업 구역 & 디자인 토큰 명세

여러 명이 동시에 작업해도 **git 충돌이 나지 않도록** 파일 소유권을 정리한 문서다.
처음 합류했다면 이 문서만 읽어도 작업을 시작할 수 있다.

> 화면을 **어떻게 짜는지**(페이지 골격·네이밍·상태 처리·피드백)는 [CONVENTIONS.md](CONVENTIONS.md) 참조.
> 이 문서는 **누가 어떤 파일을 건드리는지**를 다룬다.

---

## 0. 30초 요약

| 하고 싶은 것 | 고칠 파일 |
|---|---|
| 내 화면 레이아웃 짜기 | `features/<내기능>/` 안에서만. 남의 파일 볼 일 없음 (골격은 `AppScaffold`) |
| 내 화면에 더미 데이터 넣기 | `data/mock/mock_<내기능>.dart` |
| 새 화면 추가하기 | `app_routes.dart`(내 구역 1줄) + `features/<내기능>/<내기능>_routes.dart` |
| 여백·모서리 정하기 | 고치지 말고 `AppSpacing.` / `AppRadius.` 에서 **골라 쓰기** |
| 색·글자 정하기 | 고치지 말고 `AppColors.` / `AppTextStyles.` 에서 **골라 쓰기** |

**딱 하나만 기억할 것 — 공통 파일에 뭔가 추가할 때는 파일 맨 아래가 아니라 "내 담당 구역 주석" 아래에 넣는다.**
5명이 전부 파일 끝에 붙이면 5명 전부 충돌한다. 구역을 지키면 서로 다른 줄이라 git이 알아서 합쳐준다.

---

## 1. 파일 소유권

### 🟢 내 것 — 마음대로 고쳐도 됨 (충돌 없음)

```
lib/features/<기능>/*_page.dart          화면 본체
lib/features/<기능>/widgets/             그 화면 전용 위젯
lib/features/<기능>/<기능>_routes.dart    내 화면 등록표
lib/data/mock/mock_<기능>.dart            내 더미 데이터
```

담당 구역은 아래와 같다.

| 담당 | 화면 폴더 | 라우트 등록표 | 더미 데이터 |
|---|---|---|---|
| 홈 | `features/home/` | `home_routes.dart` | `mock_home.dart` |
| 일기 | `features/diary/` | `diary_routes.dart` | `mock_diary.dart` |
| 정책 | `features/policy/` | `policy_routes.dart` | `mock_policy.dart` |
| 지도 | `features/map/` (지도 화면) | `map_routes.dart` | `mock_map.dart` |
| 주거 | `features/map/housing_*.dart` | `housing_routes.dart` | `mock_housing.dart` |
| 커뮤니티 | `features/community/` | `community_routes.dart` | `mock_community.dart` |

> 주거 화면 파일은 `features/map/` 안에 있지만 담당자가 다르다.
> 라우트 등록표와 더미 데이터는 지도와 분리되어 있으니 자기 파일만 건드리면 된다.

### 🟡 공통 — 내 구역에만 한 줄 추가

```
lib/core/router/app_routes.dart     라우트 이름 상수 (구역별 주석 있음)
lib/data/models.dart                모델 정의
```

파일 안에 `// ── 청년 정책 ──` 같은 구역 주석이 있다. **자기 구역 안에** 추가한다.

### 🔴 공통 — 혼자 고치지 말 것 (팀 합의 필요)

```
lib/core/theme/app_colors.dart      색
lib/core/theme/app_text_styles.dart 글자 스타일
lib/core/theme/app_spacing.dart     여백 · 모서리 · 높이
lib/core/theme/app_theme.dart       컴포넌트 전역 기본값
lib/core/router/app_router.dart     라우팅 진입점
lib/shared/widgets/                 여러 기능이 함께 쓰는 위젯
lib/app.dart, lib/main.dart         앱 진입점
```

여기 값을 바꾸면 **앱 전체 화면이 같이 바뀐다.** 내 화면 하나 때문에 고치면 남의 화면이 깨진다.
값이 부족하면 임의로 추가하지 말고 팀에 먼저 이야기한다.

`app_router.dart` 는 **기능이 통째로 새로 생길 때만** 바뀐다. 화면 추가로는 고칠 일이 없다.

---

## 2. 새 화면 추가하는 법

정책 담당자가 "정책 신청 완료" 화면을 만든다고 하자.

**1단계.** `lib/core/router/app_routes.dart` 에서 `// ── 청년 정책 ──` 을 찾아 그 아래에 한 줄 추가

```dart
  // ── 청년 정책 ──────────────── 담당: 정책 · policy_routes.dart
  static const String policyDetail = '/policy-detail';
  static const String policyApplyDone = '/policy-apply-done';   // ← 추가
```

**2단계.** `lib/features/policy/policy_routes.dart` 의 `resolve()` 에 한 줄 추가

```dart
    return switch (settings.name) {
      AppRoutes.policyDetail => PolicyDetailPage(policy: args! as Policy),
      AppRoutes.policyApplyDone => const PolicyApplyDonePage(),   // ← 추가
      _ => null,
    };
```

**3단계.** `lib/features/policy/policy_apply_done_page.dart` 를 만든다.

**끝.** `app_router.dart` 는 건드리지 않는다.

이동은 이렇게 한다.

```dart
Navigator.of(context).pushNamed(AppRoutes.policyApplyDone);
```

값을 넘겨야 하면 `arguments` 에 모델을 그대로 실어 보내고, `resolve()` 에서 캐스팅한다.

---

## 3. 디자인 토큰 (= 이 프로젝트의 CSS)

Flutter에는 CSS가 없다. 스타일시트도 셀렉터도 없고, **스타일은 위젯에 직접 값으로 넣는다.**
그래서 "어떤 값을 넣어야 하는지"를 상수로 정해두고, 화면에서는 거기서 **골라 쓰기만** 한다.

에디터에서 `AppColors.` 까지만 치면 쓸 수 있는 값이 목록으로 뜬다. 외울 필요 없다.

### 3-1. 색 — `AppColors`

```dart
color: AppColors.primary          // ✅
color: const Color(0xFF17A67C)    // ❌ 화면 파일에 색 리터럴 금지
```

투명도가 필요하면 새 상수를 만들지 말고 파생시킨다.

```dart
color: AppColors.primary.withValues(alpha: 0.14)
```

카테고리 색은 직접 쓰지 않고 enum을 경유한다. 카테고리가 추가되면 `models.dart` 만 고치면 전 화면에 반영된다.

```dart
Icon(category.icon, color: category.color)
```

### 3-2. 글자 — `AppTextStyles`

| 상수 | 크기/굵기 | 용도 |
|---|---|---|
| `title` | 22 / w700 | 화면 대제목, 큰 금액 |
| `sectionTitle` | 16 / w700 | 섹션 헤더, 카드 제목 |
| `body` | 14 / w500 | 본문 |
| `bodyMuted` | 14 / w500 | 보조 본문(회색) |
| `caption` | 12 / w500 | 라벨, 설명 |
| `captionTiny` | 11 / w500 | 메타 정보, 해시태그 |
| `amount` | 18 / w700 | 금액 강조 |
| `button` | 15 / w700 | 버튼 라벨 |

변형은 `copyWith()` 로만 한다.

```dart
style: AppTextStyles.caption.copyWith(fontWeight: FontWeight.w700)   // ✅
style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700)    // ❌
```

### 3-3. 여백 — `AppSpacing`

짝수 2단위 스케일이다. **홀수(7, 13 등)는 쓰지 않는다.**

```dart
AppSpacing.gap2  gap4  gap6  gap8  gap10  gap12  gap14  gap16  gap20  gap24
```

화면 단위 여백은 이름이 따로 있다. 모든 화면이 같아야 하는 값이다.

| 상수 | 값 | 용도 |
|---|---|---|
| `AppSpacing.screenH` | 16 | 화면 좌우 여백 |
| `AppSpacing.screenTop` | 16 | 화면 최상단 여백 |
| `AppSpacing.screenBottom` | 28 | 스크롤 화면 맨 아래 여유 |
| `AppSpacing.cardPad` | 16 | 카드 안쪽 여백 기본값 |
| `AppSpacing.cardPadTight` | 14 | 좁은 카드·배너 |
| `AppSpacing.cardPadWide` | 18 | 히어로 카드처럼 넓은 여백 |

```dart
padding: const EdgeInsets.all(AppSpacing.cardPad),                    // ✅
padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screenH),  // ✅
padding: const EdgeInsets.all(17),                                    // ❌
```

### 3-4. 모서리 둥글기 — `AppRadius`

용도별로 정해져 있다. 같은 용도면 같은 값을 쓴다.

| 상수 | 값 | 용도 |
|---|---|---|
| `AppRadius.small` | 8 | 작은 뱃지·썸네일 |
| `AppRadius.icon` | 10 | 작은 아이콘 박스 |
| `AppRadius.button` | 12 | 버튼·입력필드·카드 안쪽 패널 |
| `AppRadius.banner` | 14 | 경고 배너·팁 카드 |
| `AppRadius.card` | 16 | 카드 기본값 |
| `AppRadius.hero` | 18 | 예산 히어로 카드 |
| `AppRadius.sheet` | 20 | 바텀시트 상단 |
| `AppRadius.chip` | 999 | 완전 라운드 (칩·진행바·아바타) |

### 3-5. 높이 — `AppSizes`

`app_theme.dart` 가 전역 기본값으로 이미 적용한다. 화면에서 다시 지정할 일은 거의 없다.

| 상수 | 값 | 용도 |
|---|---|---|
| `AppSizes.buttonHeight` | 52 | 하단 주 버튼 |
| `AppSizes.buttonHeightCompact` | 44 | 카드 안 작은 버튼 |
| `AppSizes.bottomNavHeight` | 62 | 하단 네비게이션 |

### 3-6. 토큰에 없는 값이 필요하면

1. 먼저 **가장 가까운 토큰**을 쓸 수 있는지 본다. 대부분 쓸 수 있다.
2. 정말 안 되면 숫자를 쓰되 **왜 예외인지 주석을 단다.**
   ```dart
   // 세그먼트 토글 트랙의 광학적 여백. 스케일 밖 1회성 값.
   padding: const EdgeInsets.all(3),
   ```
3. 그 값이 여러 화면에서 반복되면 그때 팀에 토큰 추가를 제안한다.

**혼자 판단해서 `app_spacing.dart` 에 상수를 추가하지 않는다.**

---

## 4. 색 리터럴이 허용되는 예외

아래 세 곳의 색은 **테마가 아니라 데이터/목업**이라 `AppColors` 로 옮기지 않는다. 확장하지도 않는다.

| 위치 | 이유 |
|---|---|
| `data/mock/mock_community.dart` 아바타·썸네일 색 | 실서비스에선 이미지 URL로 교체됨 |
| `features/map/widgets/map_canvas.dart` 배경·블록·도로 | 지도 SDK 교체 시 파일 통째로 삭제될 목업 |
| `shared/widgets/pig_mascot.dart` 마스코트 배경 | 이미지 에셋 교체 예정 자리표시자 |

---

## 5. 커밋 전 확인

둘 다 통과해야 한다.

```bash
flutter analyze
```

```bash
flutter test
```

`analysis_options.yaml` 이 `prefer_const_constructors` 를 켜둔 상태라, 상수로 만들 수 있는 위젯에
`const` 를 빠뜨리면 경고가 난다. 경고 문구대로 `const` 를 붙이면 된다.

---

## 6. 충돌이 났다면

당황할 일이 아니다. 이 프로젝트에서 나는 충돌은 대부분 **"둘 다 남기면 되는"** 종류다.

```
<<<<<<< HEAD
  static const String policyApplyDone = '/policy-apply-done';
=======
  static const String policyCompare = '/policy-compare';
>>>>>>> feature/policy-compare
```

이런 건 `<<<<<<<`, `=======`, `>>>>>>>` 세 줄만 지우고 두 줄 다 남기면 끝이다.

같은 줄을 서로 다르게 고친 게 아니라면 대부분 이 경우다.
애매하면 지우지 말고 팀에 물어본다.
