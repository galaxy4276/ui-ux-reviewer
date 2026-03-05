# Nielsen Norman Group — 10 Usability Heuristics

출처: https://www.nngroup.com/articles/ten-usability-heuristics/ (Updated Jan 2024)

## 10 Heuristics 상세

### H1: Visibility of System Status
사용자가 지금 무슨 일이 일어나는지 항상 알 수 있어야 한다.
- 로딩 → 스피너, 스켈레톤, 진행률 표시
- 제출 완료 → 성공 메시지
- 오류 발생 → 즉시 피드백
- **모바일**: 400ms 이상 작업은 반드시 로딩 표시 (Doherty Threshold)

### H2: Match Between System and the Real World
시스템 용어가 아닌 사용자 언어를 사용한다.
- 기술 에러 코드 대신 이해 가능한 메시지
- 아이콘은 현실 사물과 메타포 연결
- 날짜/수 포맷은 지역 관습 따르기

### H3: User Control and Freedom
실수 취소, 작업 되돌리기를 항상 제공한다.
- "취소" 버튼 항상 제공
- 삭제 전 확인 다이얼로그
- 뒤로가기로 이전 상태 복원
- **모바일**: iOS 스와이프-백 제스처 방해 금지

### H4: Consistency and Standards
같은 기능은 같은 레이블, 색상, 위치를 사용한다.
- 플랫폼 컨벤션 따르기 (Jakob's Law)
- 앱 내부 일관성 + 플랫폼 일관성 모두 필요
- 아이콘 의미 통일

### H5: Error Prevention
에러가 발생하기 전에 방지한다.
- 입력 유효성 실시간 검사
- 위험한 액션은 확인 단계 추가
- 선택지 제한 (자유 텍스트보다 선택 UI)

### H6: Recognition Rather than Recall
사용자가 기억할 필요 없이 화면에서 인식할 수 있어야 한다.
- 메뉴 항목, 버튼 레이블 항상 노출
- 이전 입력값 자동완성/저장
- 현재 위치 표시 (브레드크럼, 탭 하이라이트)

### H7: Flexibility and Efficiency of Use
초보와 숙련 사용자 모두 효율적으로 사용할 수 있어야 한다.
- 단축키, 제스처 (숙련자)
- 설명, 툴팁, 가이드 (초보자)
- 자주 쓰는 기능 빠른 접근

### H8: Aesthetic and Minimalist Design
불필요한 정보나 요소를 제거한다.
- 한 화면에 한 가지 주요 목적
- 장식용 요소 최소화
- 정보 계층 구조 명확화

### H9: Help Users Recognize, Diagnose, and Recover from Errors
오류 메시지는 문제를 정확히 설명하고 해결책을 제시해야 한다.
- "오류가 발생했습니다" (X) → "네트워크 연결을 확인해주세요" (O)
- 에러 코드 노출 금지 (사용자용 메시지 별도)
- 복구 버튼 제공 ("다시 시도", "홈으로")

### H10: Help and Documentation
도움말은 맥락 내에서 제공한다.
- 복잡한 기능 옆에 ? 아이콘
- 빈 상태(Empty State)에 안내 문구
- 온보딩 시 기능 설명

---

## Good Redundancy (NNg)

> "It is not always best to restrict users to a single route to a given destination."

동일 목적지에 대한 **다중 진입점은 좋은 중복(Good Redundancy)**이다. 조건:
1. 두 진입점이 같은 목적지로 연결
2. 서로 다른 인지 채널 (시각 vs 텍스트)
3. 다른 사용자 유형 커버 (탐색형 vs 목적형)

나쁜 중복: 같은 레이블의 링크가 2개 → 사용자 혼란
좋은 중복: 이미지 배너 + 텍스트 메뉴 → 다른 사용 패턴 커버

## Progressive Disclosure (NNg)

1. 처음에는 가장 중요한 옵션만 노출
2. 보조 기능은 요청 시 공개
3. 모바일에서 특히 중요

## Mobile UX 핵심 원칙 (NNg)
- 인터럽션 대비: 상태 저장, 재개 가능
- 콘텐츠 우선순위화 필수 (화면이 작다)
- 기기 기능 활용 (카메라, GPS 등)
- 한 손 조작 고려: 주요 액션은 엄지 도달 범위 내
