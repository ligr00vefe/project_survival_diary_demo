# CLAUDE.md

이 저장소의 AI 작업 지침은 `AGENTS.md` 를 정본으로 관리한다.
ChatGPT Codex 와 Claude Code 가 동일한 내용을 참조하도록, 여기서는 내용을 중복하지 않고 import 한다.

@AGENTS.md

---

## Claude Code 전용 메모

- 작업 시작 전 `AGENTS.md` 의 **2. 작업 규칙** 을 먼저 확인한다.
- 파일 수정 후 `flutter analyze` 무경고 · `flutter test` 통과를 확인하고 결과를 보고한다.
- 이 프로젝트는 **뷰 단 프로토타입**이다. 요청받지 않은 기능 구현(API·DB·상태관리 도입)을 임의로 추가하지 않는다.
- 색상·텍스트 스타일을 화면 파일에 직접 선언하려는 상황이면, 먼저 `AppColors` / `AppTextStyles` 에
  추가할 값인지 판단하고 사용자에게 확인한다.
