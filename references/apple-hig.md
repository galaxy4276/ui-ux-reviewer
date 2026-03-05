# Apple Human Interface Guidelines — 모바일 핵심 가이드

출처: https://developer.apple.com/design/human-interface-guidelines/

## 핵심 설계 원칙

### Hierarchy (계층)
컨트롤과 UI 요소가 그 아래 콘텐츠를 부각시키는 명확한 시각 계층 구조.
- 타이포그래피 크기로 정보 중요도 표현
- Primary / Secondary / Tertiary 액션 구분
- 색상 대비로 CTA 강조

### Harmony (조화)
하드웨어와 소프트웨어의 동심원적 디자인과 조화.
- 시스템 컴포넌트 우선 사용
- 플랫폼 제스처 준수

### Consistency (일관성)
플랫폼 컨벤션 적용 → 창 크기, 디스플레이에 걸쳐 적응.

---

## Layout & Safe Area

### Safe Area 필수 준수
```swift
// iOS에서는 SafeAreaInsets 반드시 적용
// React Native:
import { useSafeAreaInsets } from 'react-native-safe-area-context';
const insets = useSafeAreaInsets();
```

- **Dynamic Island** (iPhone 14 Pro+): 상단 영역 침범 금지
- **Home Indicator**: 하단 34pt 확보
- **노치**: 상단 safe area 준수

### Layout Grid
- 표준 여백: **16pt** (좌우)
- 콘텐츠 영역과 터치 타겟 명확히 구분
- 텍스트 최적 읽기 너비 유지

---

## Touch Targets

### 최소 크기
- **44 × 44pt** 이상 (Apple 공식 권장)
- 시각적 크기가 작더라도 터치 영역은 44pt 유지
- 버튼 간 간격: 최소 8pt

### 버튼 형태
- **Primary 액션**: 전체 너비 캡슐형 버튼 선호
- **원형/캡슐형 선호**: 모서리에 시선 분산 방지
- visionOS: 버튼 중심 간격 최소 60pt

---

## Buttons

### 스타일 계층
1. **Filled**: 주요 액션 (배경색 채움)
2. **Tinted**: 보조 액션 (연한 배경)
3. **Gray**: 중립 액션
4. **Plain**: 최소 강조

### 전체 너비 버튼
Primary 액션에는 화면 너비 전체 버튼 선호 → 터치 면적 최대화.

### 도움말 버튼
대화 상자에서 닫기 버튼과 반대편에 배치.

---

## Accessibility

### VoiceOver 지원
- 모든 아이콘/이미지에 의미 있는 `accessibilityLabel` 필수
- `accessibilityRole` 명시 (button, image, header 등)
- 포커스 순서: 화면 상단 → 하단, 좌 → 우

```tsx
// React Native 예시
<Pressable
  accessibilityLabel="내 프로필 보기"
  accessibilityRole="button"
  onPress={handlePress}
>
```

### 동적 타입 (Dynamic Type)
- 시스템 폰트 크기 설정 존중
- `allowsFontScaling` 비활성화 금지
- 최소 폰트 크기: Body 17pt, Caption 12pt

### 색맹 대응
- 색상만으로 상태 전달 금지 → 아이콘 또는 텍스트 보완
- 색맹 시뮬레이션으로 테스트 (Simulator → Accessibility)

### Assistive Access
인지 장애 사용자를 위한 단순화 모드 지원:
- 큰 버튼, 단순한 레이아웃
- 최소 인지 부하

---

## Navigation

### 모달 사용 제한
- 컨텍스트에서 임시 벗어날 때만 모달 사용
- 단순 정보는 모달 대신 인라인 또는 화면 전환
- 타이머 기반 자동 닫힘 지양 (접근성 문제)

### 제스처
- 좌→우 스와이프: 뒤로가기 (방해 금지)
- 탭: 주요 탐색
- 길게 누르기: 컨텍스트 메뉴 (보조 액션)

---

## Colors

### 시맨틱 색상 사용 권장
- `systemBackground`: 배경 (다크모드 자동 대응)
- `label`, `secondaryLabel`: 텍스트
- `tintColor`: 브랜드 강조색

### 대비
- WCAG AA 기준 4.5:1 이상 (일반 텍스트)
- Large Text (18pt+): 3:1 이상

---

## 주요 체크리스트 (React Native 개발 시)

```
□ useSafeAreaInsets 적용 (모든 페이지)
□ 터치 타겟 44pt 이상
□ accessibilityLabel 모든 아이콘에 추가
□ accessibilityRole 명시
□ 색상만으로 상태 표현 안 함
□ 뒤로가기 제스처 방해 없음
□ 로딩 상태 항상 표시
□ 오류 상태 복구 버튼 제공
```
