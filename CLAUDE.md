# CLAUDE.md

이 저장소의 AI 작업 지침은 `AGENTS.md` 를 정본으로 관리한다.
ChatGPT Codex 와 Claude Code 가 동일한 내용을 참조하도록, 여기서는 내용을 중복하지 않고 import 한다.

@AGENTS.md

---

## Claude Code 전용 메모

- 작업 시작 전 `AGENTS.md` 의 **2. 작업 규칙** 을 먼저 확인한다.
- 파일 수정 후 `flutter analyze` 무경고 · `flutter test` 통과를 확인하고 결과를 보고한다.
- 이 프로젝트는 **뷰 단 프로토타입**이다. 요청받지 않은 기능 구현(API·DB·상태관리 도입)을 임의로 추가하지 않는다.
- 색상·텍스트 스타일·여백을 화면 파일에 직접 선언하려는 상황이면, 먼저 `AppColors` / `AppTextStyles` /
  `AppSpacing` / `AppRadius` 에 추가할 값인지 판단하고 사용자에게 확인한다. **토큰 파일에 상수를 임의로 추가하지 않는다.**
- **파일 소유권을 지킨다.** `data/mock/mock_<기능>.dart` 와 `features/<기능>/<기능>_routes.dart` 는
  해당 기능 담당자의 파일이다. 작업 중인 기능과 무관한 파일은 수정하지 않는다. 상세는 `docs/OWNERSHIP.md`.
- 공통 파일(`app_routes.dart`, `models.dart`)에 추가할 때는 파일 끝이 아니라 **해당 기능 구역 주석 아래**에 넣는다.
- 기존 화면의 숫자 리터럴을 토큰으로 바꿀 때는 **시각적 변화가 없는 1:1 치환만** 한다.
  값이 달라지면(예: 3 → 4) 임의로 반올림하지 말고 리터럴을 유지한 뒤 사유를 주석으로 남긴다.
- 새 화면을 만들 때는 `docs/CONVENTIONS.md` 의 규약을 따른다. `Scaffold` 대신 `AppScaffold`,
  피드백은 `AppSnackBar` / `ConfirmDialog`, 목록은 빈 상태(`EmptyStateView`) 분기를 포함한다.
- 공통 위젯을 새로 만들기 전에 `docs/CONVENTIONS.md` 7절 카탈로그에 이미 있는지 확인한다.
  `shared/widgets/` 에 위젯을 추가하는 것은 되돌리기 어려우므로 사용자에게 확인한다.
