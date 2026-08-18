# tikz-patent

특허 명세서 **도면**(KIPO/USPTO 관례)을 TikZ로 생성하는 Claude Code 스킬.
논문 그림용이 아니다 — 등록특허 도면의 문법(부호 박스 밖+물결 지시선, 직교 배선,
S번호 흐름도, 흑백 0.35pt 선, A4 별지, "도 N" 캡션)을 강제한다.

| 블록도 | 흐름도 |
|---|---|
| ![block](samples/block.png) | ![flow](samples/flow.png) |

## 설치

```bash
git clone https://github.com/fbdeme/tikz-patent ~/.claude/skills/tikz-patent
```

## 요구사항

- TeX Live (`lualatex`, TikZ, `fontspec`, `geometry`)
- CJK 폰트 (기본: Noto Sans CJK KR — 없으면 템플릿의 `\setmainfont`만 교체)
- `pdftoppm` (poppler-utils)

## 사용

Claude Code에서 "특허 도면 그려줘" 류 요청 시 자동 발동. 수동으로는:

```bash
cp templates/block.tex my_fig1.tex   # 노드·부호·좌표만 수정
scripts/build.sh my_fig1.tex         # → my_fig1.pdf + my_fig1-1.png
```

규율 두 가지: ①도면 부호는 명세서 【부호의 설명】과 일치시킬 것(새 부호 발명 금지),
②렌더된 PNG를 눈으로 확인할 것 — 변환 후 육안 검사가 QC다.

⚠️ 출원 전 발명 내용이 담긴 도면을 공개 저장소에 올리지 말 것(자기공지 리스크).
이 repo의 템플릿·샘플은 범용 라벨만 사용한다.

## 참고한 것

- 실제 등록특허 도면 관례: US12243066B1, KR102692549B1, KR102420770B1
- 부호·지시선 자동화 아이디어: [eyalk11/patent_drawings](https://github.com/eyalk11/patent_drawings)
- 도면 QC 규칙 참고: [RobThePCGuy/Claude-Patent-Creator](https://github.com/RobThePCGuy/Claude-Patent-Creator)
