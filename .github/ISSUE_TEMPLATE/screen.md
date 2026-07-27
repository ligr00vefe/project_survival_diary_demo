---
name: 화면 작업
about: 뷰 페이지 추가 또는 기존 화면 수정
title: "[담당] NN. "
labels: ui
assignees: ''
---

## 개요
<!-- 어떤 화면인지, 어느 흐름에 속하는지 한두 줄 -->

## 작업 내용
- [ ]
- [ ]

## 관련 파일
<!-- 내 담당 구역 파일만 적는다. 공통 파일을 적어야 한다면 왜 필요한지 함께 -->
- `lib/features/<기능>/`
- `lib/data/mock/mock_<기능>.dart`

---

### 시작 전 확인

- 파일 소유권 · 디자인 토큰 → [docs/OWNERSHIP.md](https://github.com/ligr00vefe/project_survival_diary_demo/blob/main/docs/OWNERSHIP.md)
- 페이지 골격 · 네이밍 · 상태 처리 → [docs/CONVENTIONS.md](https://github.com/ligr00vefe/project_survival_diary_demo/blob/main/docs/CONVENTIONS.md)

<details>
<summary>새 화면 추가 체크리스트 (펼치기)</summary>

```
□ AppRoutes 의 내 담당 구역에 라우트 상수 추가 (파일 맨 끝 X)
□ features/<내기능>/<내기능>_routes.dart 의 resolve() 에 연결
□ 페이지 파일 생성 — Scaffold 가 아니라 AppScaffold 사용
□ 숫자 대신 AppSpacing / AppRadius, 색은 AppColors, 글자는 AppTextStyles
□ 목록 화면이면 빈 상태(EmptyStateView) 처리
□ 저장·등록 후 피드백은 AppSnackBar
□ flutter analyze 무경고 · flutter test 통과
```

`AppRouter` 는 수정하지 않는다. 다른 기능의 `mock_*.dart` 는 읽기만 한다.

</details>
