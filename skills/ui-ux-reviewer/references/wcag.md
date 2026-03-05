# WCAG (Web Content Accessibility Guidelines) — 모바일 체크리스트

출처: https://www.w3.org/TR/wcag-3.0/ (WCAG 3.0 초안 + WCAG 2.2 현행 기준)

## WCAG 레벨
- **A**: 최소 접근성 요구사항 (필수)
- **AA**: 표준 접근성 (권장, 법적 기준)
- **AAA**: 최고 접근성

---

## 1. 인식 가능성 (Perceivable)

### 1.1 텍스트 대안 (Level A)
모든 비텍스트 콘텐츠에 텍스트 대안 제공.

```tsx
// 아이콘 버튼
<Pressable accessibilityLabel="좋아요">
  <HeartIcon />
</Pressable>

// 장식 이미지 (스크린 리더 무시)
<Image accessibilityElementsHidden={true} />

// 정보 이미지
<Image accessibilityLabel="프로필 사진: 홍길동" />
```

### 1.3 적응 가능 (Level A)
정보와 구조를 여러 방식으로 표현.

```tsx
// accessibilityRole로 역할 명시
<Text accessibilityRole="header">섹션 제목</Text>
<Pressable accessibilityRole="button">...</Pressable>
<TextInput accessibilityRole="search" />
```

### 1.4 구별 가능 (Level AA)

**색상 대비 기준**:
| 텍스트 유형 | 최소 대비 |
|------------|---------|
| 일반 텍스트 (< 18pt) | 4.5:1 |
| 큰 텍스트 (≥ 18pt, bold ≥ 14pt) | 3:1 |
| UI 컴포넌트/그래픽 | 3:1 |

**색상만으로 의미 전달 금지**:
```tsx
// ❌ 색상만으로 승인/거절
<View style={{ backgroundColor: isApproved ? 'green' : 'red' }}>
  <Text>상태</Text>
</View>

// ✅ 색상 + 텍스트 + 아이콘
<View style={{ backgroundColor: isApproved ? '#12B76A' : '#F04438' }}>
  <Icon name={isApproved ? 'check' : 'x'} />
  <Text>{isApproved ? '승인됨' : '거절됨'}</Text>
</View>
```

---

## 2. 운용 가능성 (Operable)

### 2.1 키보드 접근 (Level A)
모든 기능을 키보드(또는 스위치 컨트롤)로 조작 가능.
- 모든 인터랙티브 요소에 포커스 가능해야 함
- `focusable={true}` (필요 시)

### 2.4 탐색 가능 (Level AA)

**포커스 순서** (SC 2.4.3):
- 논리적 순서 (상단 → 하단, 좌 → 우)
- 모달 열릴 때 포커스 모달 내로 이동
- 모달 닫힐 때 트리거 요소로 포커스 복귀

**링크 목적** (SC 2.4.4):
```tsx
// ❌ 맥락 없는 레이블
<Pressable accessibilityLabel="여기">클릭</Pressable>

// ✅ 명확한 목적
<Pressable accessibilityLabel="프로필 편집 화면으로 이동">
  <EditIcon />
</Pressable>
```

### 2.5 입력 방식 (Level A, WCAG 2.1+)

**타겟 크기** (SC 2.5.8, AA):
- 최소 24×24 CSS px (WCAG 2.2)
- 권장: 44×44pt (Apple HIG)

**포인터 제스처** (SC 2.5.1):
- 드래그, 멀티터치가 필요한 기능은 단일 탭 대안 제공

---

## 3. 이해 가능성 (Understandable)

### 3.3 입력 지원

**오류 식별** (SC 3.3.1, Level A):
```tsx
// 오류 상태
<TextInput
  accessibilityLabel="이메일 주소"
  accessibilityInvalid={hasError}
  accessibilityErrorMessage={errorMessage}
/>
<Text role="alert">{errorMessage}</Text>
```

**오류 제안** (SC 3.3.3, Level AA):
- 오류 메시지에 수정 방법 포함
- "이메일 형식이 올바르지 않습니다. example@email.com 형식으로 입력해주세요."

**중복 입력 방지** (SC 3.3.7, Level A — WCAG 2.2 신규):
- 같은 정보를 두 번 입력하지 않아도 되도록
- 이전 입력값 자동 채우기 또는 선택 가능하게

---

## 4. 견고성 (Robust)

### 4.1 호환성

**이름, 역할, 값** (SC 4.1.2, Level A):
```tsx
// 상태 변화 알림
<Switch
  accessibilityLabel="푸시 알림"
  accessibilityRole="switch"
  // 상태는 자동으로 on/off 읽힘
/>

// 토글 버튼
<Pressable
  accessibilityLabel="알림 설정"
  accessibilityRole="togglebutton"
  accessibilityState={{ checked: isEnabled }}
/>
```

**상태 메시지** (SC 4.1.3, Level AA):
- 화면 변화 없이 상태 업데이트 시 알림
```tsx
// Toast, 저장 완료 등
<Text accessibilityLiveRegion="polite">저장되었습니다</Text>
<Text accessibilityLiveRegion="assertive">오류가 발생했습니다</Text>
```

---

## React Native 접근성 빠른 참조

```tsx
// 기본 패턴
<Pressable
  accessible={true}
  accessibilityLabel="설명적 레이블"
  accessibilityRole="button"  // button | link | image | header | search | switch | checkbox | radio
  accessibilityState={{ disabled: false, selected: false }}
  accessibilityHint="화면 이동 힌트 (선택)"
/>

// 텍스트 그룹화 (관련 텍스트를 하나로 읽기)
<View accessible={true} accessibilityLabel="홍길동, 23세, 서울대학교">
  <Text>홍길동</Text>
  <Text>23세</Text>
  <Text>서울대학교</Text>
</View>

// 스크린 리더 숨기기
<View importantForAccessibility="no-hide-descendants">
  {/* 장식 요소 */}
</View>

// 알림
<Text accessibilityLiveRegion="polite">동적 업데이트 텍스트</Text>
```

---

## 빠른 체크리스트

### 필수 (Level A)
```
□ 모든 이미지/아이콘에 accessibilityLabel
□ 모든 인터랙티브 요소에 accessibilityRole
□ 포커스 순서 논리적
□ 색상만으로 상태 표현 안 함
□ 오류 메시지 명확 + 해결책 포함
□ 동일 프로세스 내 중복 입력 없음
```

### 권장 (Level AA)
```
□ 텍스트 대비 4.5:1 이상
□ 터치 타겟 최소 24×24pt (권장 44×44pt)
□ accessibilityState 상태 반영
□ 동적 변경 사항 liveRegion 알림
□ 포커스 트랩 (모달 진입/이탈 시)
```
