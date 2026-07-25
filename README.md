# 젬짱 (gemjjang) — Codex Pet

Gemini 모에화 메스가키 소녀 마스코트. 터미널 구석에서 실실 웃고, 뛰고, 타이핑하고, 실패하면 시무룩해진다.

![preview](preview.png)

## 스펙

| 항목 | 값 |
|---|---|
| 아틀라스 | 1536 × 1872 (webp, alpha) |
| 그리드 | 8열 × 9행 · 셀 192 × 208 |
| 상태 | 9종 (idle / running-right / running-left / waving / jumping / failed / waiting / working / review) |
| 프레임 | 6 · 8 · 8 · 4 · 5 · 8 · 6 · 6 · 6 |

## 설치

### 방법 1 — 수동 복사

`pets/gemjjang` 폴더를 Codex 펫 디렉토리에 그대로 복사한다.

```
Windows : %USERPROFILE%\.codex\pets\
macOS   : ~/.codex/pets/
Linux   : ~/.codex/pets/
```

복사 후 Codex 데스크톱에서 **Settings → Appearance → Pets** → (필요하면 Force Reload / 재시작) → `젬짱` 선택 → `/pet` 으로 소환.

### 방법 2 — 스크립트

```bash
# macOS / Linux
./install.sh
```

```powershell
# Windows PowerShell
./install.ps1
```

## 제작

- 캐릭터 컨셉 → 이미지 1장 생성 (Illustrious 계열 + 캐릭터 LoRA)
- 상태별 포즈 키프레임 (Qwen-Image-Edit)
- 각 상태를 WAN i2v로 실제 애니메이션 영상화 → 루프 검출 후 프레임 샘플링
- 배경 매팅 (INSPYRENET) — 재그리기 없이 매팅만 해 원본 화질 유지
- 잔여물 수동 정리 후 아틀라스 조립 · 규격 검증

## 라이선스

개인 사용 및 재배포 자유. 상업적 이용 시 문의.
