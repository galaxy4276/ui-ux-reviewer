# UI/UX Reviewer — Claude Code Skill

> UI/UX 품질을 **4대 권위 기준**으로 분석하고 개선안을 제안하는 Claude Code 스킬

[![Claude Code](https://img.shields.io/badge/Claude%20Code-Skill-7A4AE2?style=flat-square)](https://github.com/anthropics/claude-code)

---

## 평가 기준

| 기준 | 설명 |
|------|------|
| **NNg 10 Heuristics** | Jakob Nielsen의 10가지 사용성 휴리스틱 |
| **Laws of UX** | Fitts's Law, Hick's Law, Miller's Law 등 심리학 기반 UX 법칙 |
| **Apple HIG** | Apple Human Interface Guidelines (모바일 최적화) |
| **WCAG 2.2** | 웹 콘텐츠 접근성 지침 (A / AA 레벨) |

---

## 설치

### 방법 1: 스크립트 (권장)

```bash
git clone https://github.com/galaxy4276/ui-ux-reviewer.git
cd ui-ux-reviewer
bash install.sh
```

### 방법 2: 수동

```bash
mkdir -p ~/.claude/skills/ui-ux-reviewer/references
cp SKILL.md ~/.claude/skills/ui-ux-reviewer/
cp references/*.md ~/.claude/skills/ui-ux-reviewer/references/
```

Claude Code를 재시작하면 스킬이 활성화됩니다.

---

## 사용법

Claude Code에서 아래 트리거 중 하나를 입력하면 자동으로 스킬이 실행됩니다:

```
UX 리뷰해줘
UI 점검해줘
ux review
ui audit
이 화면 괜찮아?
이 패턴 맞아?
접근성 문제 있어?
NNg 기준으로 봐줘
Laws of UX 적용해줘
HIG 기준으로 확인해줘
```

---

## 출력 예시

```markdown
## UI/UX 리뷰: ProfileCard

### 요약
전반적으로 구조는 양호하나, 접근성과 터치 타겟 크기 개선이 필요합니다.

### 이슈 목록
| # | 심각도 | 기준 | 이슈 | 개선 방향 |
|---|--------|------|------|-----------|
| 1 | 🔴 | WCAG 1.1.1 | 아이콘에 accessibilityLabel 없음 | accessibilityLabel 추가 |
| 2 | 🟡 | Fitts's Law | 좋아요 버튼 32×32pt | 최소 44×44pt로 확장 |
| 3 | 🟢 | NNg #1 | 로딩 중 피드백 없음 | 스켈레톤 UI 추가 권장 |

### 잘 된 점
- Safe Area 올바르게 적용됨
- 색상 + 텍스트 조합으로 상태 표현
```

---

## 심각도 기준

| 심각도 | 의미 |
|--------|------|
| 🔴 Critical | 사용 불가 수준, 접근성 차단, 데이터 손실 위험 |
| 🟡 Warning | 사용성 저하, 이탈률 증가 가능, 권장 수정 |
| 🟢 Suggestion | 개선하면 좋지만 필수 아님 |

---

## 파일 구조

```
ui-ux-reviewer/
├── SKILL.md                    # 메인 스킬 정의
├── references/
│   ├── nngroup.md              # NNg 10 Heuristics 상세
│   ├── laws-of-ux.md           # Laws of UX 상세
│   ├── apple-hig.md            # Apple HIG 모바일 가이드
│   └── wcag.md                 # WCAG 접근성 체크리스트
├── install.sh                  # 자동 설치 스크립트
└── README.md
```

---

## Claude Code란?

[Claude Code](https://github.com/anthropics/claude-code)는 Anthropic의 공식 CLI로, 스킬(Skill) 시스템을 통해 도메인 특화 지식과 워크플로우를 확장할 수 있습니다.

---

## 라이선스

MIT
