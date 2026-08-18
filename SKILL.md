---
name: tikz-patent
description: "Draw KIPO/USPTO-convention patent drawings (특허 도면 별지) as vector PDF+PNG with TikZ+lualatex — block diagrams with reference numerals OUTSIDE boxes on squiggle leader lines, flowcharts with S-numbers, start/end terminators and labeled decision diamonds, orthogonal-only routing, thin B/W line art on A4, verified by rendering and visual comparison against real registered patents. NOT for paper figures (use tikz-figure). Triggers on: 특허 도면, 도면 그려줘, patent drawing, patent figure, 도 N 블록도, 도면 별지, KIPO drawing, 특허 그림."
metadata:
  version: "1.0"
  status: active
  related_skills:
    - tikz-figure
    - ascii-diagram
---

# TikZ-Patent — 특허 도면 (KIPO/USPTO 관례) 생성

논문 그림이 아니라 **특허 명세서 도면**을 그린다. tikz-figure의 학회 루브릭·컬러·시각적 매력
기준은 여기서 전부 금지 — 심사관·변리사가 보는 "특허룩"의 문법만 따른다.

## 관례 5 — "특허스러움"의 문법 (실제 등록특허 실측: US12243066B1 FIG.1-2, KR102692549B1 도면1-3)

1. **부호는 박스 밖** 좌상단 + **물결 지시선**으로 연결 (`\rnum` 매크로). 박스 안 구석에 넣은
   부호 = 초안 티의 1번 원인.
2. **직교 배선만** (`--++`, `|-`, `-|`). 대각선 금지. 화살촉은 Stealth. 같은 박스에 두 화살이
   들어오면 `([yshift=±3mm]box.west)`로 분리.
3. **흐름도**: 시작/종료 캡슐 단자 + 단계마다 **S번호**(박스 오른쪽 수평 직선 지시선,
   `\snum` 매크로) + 분기는 마름모(`dec` 스타일)에 **예/아니오 에지 라벨 필수**.
4. **관용 도형 어휘**: 실린더=DB/저장소, 구름=네트워크, 점선 테두리=장치 경계·선택 구성,
   속 빈 블록 화살표=주요 데이터 흐름(라벨 내장). (`shapes.geometric`, `shapes.symbols`)
5. 가는 균일 흑선(**0.35pt**), 직각 사각형, 고딕(Noto Sans CJK KR), 캡션 "도 N" 하단 중앙.
   컬러·음영·그라데이션 금지. A4 별지 1면 1도(관례).

## 워크플로우

1. **인벤토리**: 명세서의 【도면의 간단한 설명】+【부호의 설명】에서 노드·부호 목록을 뽑는다.
   **부호를 새로 발명하지 말 것** — 도면 부호는 명세서 본문과 일치해야 한다. 흐름도 S번호를
   새로 도입하면 상세설명 문단에도 반영 필요함을 사용자에게 고지.
2. `templates/block.tex`(블록도) 또는 `templates/flow.tex`(흐름도)를 복사해 노드·에지만 수정.
3. `scripts/build.sh FILE.tex` → PDF + 150dpi PNG.
4. **QC (필수, 육안)**: 생성 PNG를 Read로 직접 열어 아래 체크리스트 확인. 가능하면 견본
   등록특허 도면과 나란히 비교. "브라우저에서 인쇄해 보는 건 QC가 아니다" — 변환된 최종
   이미지를 직접 봐야 한다.
5. 산출물(tex/pdf/png)은 해당 프로젝트 `docs/`에 저장 (스크래치패드는 휘발성).

## QC 체크리스트

- [ ] 모든 박스에 부호가 있고, 부호는 박스 밖+지시선인가
- [ ] 부호가 명세서 【부호의 설명】과 일치하는가 (새 부호 발명 금지)
- [ ] 배선이 전부 직교인가 (대각선 0)
- [ ] 흐름도라면: 단자·S번호·분기 예/아니오 라벨이 있는가
- [ ] 흑백·0.35pt 균일선·A4·"도 N" 캡션인가
- [ ] 렌더 PNG를 육안으로 확인했는가 (겹침·잘림·라운딩 잔선)

## 툴체인 (이 머신 실측 2026-08-18)

- `lualatex` + `fontspec` + **Noto Sans CJK KR** (한글). xelatex·kotex 없음.
- `pdftoppm -png -r 150` (PDF→PNG). inkscape·rsvg·graphviz·mermaid-cli 없음.
- **standalone 클래스 금지**: luatex85.sty 미설치로 컴파일 실패 →
  `article` + `[a4paper,margin=15mm]{geometry}` + `\pagestyle{empty}` (별지 형태로 오히려 적합).
- lualatex 첫 실행은 폰트 캐시 생성으로 느릴 수 있음 — timeout 여유 있게.

## 함정

- 캡슐 단자의 라운딩 반경은 **높이/2 이하** (`rounded corners=4.4mm` @ height 9mm).
  초과하면 모서리에 잔선 아티팩트.
- 긴 한글 라벨: `align=center` + `\\` 두 줄.
- `·`, `≤` 같은 유니코드는 Noto가 렌더하므로 라벨에 사용 가능
  (ascii-diagram의 금지문자 규칙은 텍스트 정렬용 — 여긴 이미지라 무관).
- 견본(비교용): 등록특허 원문 PDF의 도면 페이지 — 예: US12243066B1(FIG.1-2),
  KR102692549B1(도면1-3), KR102420770B1(도면8). Google Patents/KIPRIS에서 무료 열람.
- ⚠️ **출원 전 발명 내용이 담긴 도면·템플릿을 공개 저장소에 올리지 말 것** (자기공지 리스크).
  이 스킬의 템플릿은 범용 라벨만 사용한다 — 프로젝트별 실물 도면은 해당 프로젝트 repo에.

## 파일

- `templates/block.tex` — 블록도 템플릿 (실제 명세서 도면 7장 재제작으로 검증됨)
- `templates/flow.tex` — 흐름도 템플릿 (S번호·단자·마름모 분기, 실물 검증됨)
- `scripts/build.sh` — 컴파일+PNG 변환+aux 정리
