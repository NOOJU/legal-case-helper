# legal-case-helper

`legal-case-helper`는 부동산/금전 분쟁 관련 자료를 변호사 상담 전에 정리하기 위한 폴더 기반 템플릿입니다.

처음 사용하는 경우 먼저 **`setup-guide.html`을 브라우저로 열어주세요.**  
이 HTML 가이드에서 세팅 순서, 실행 명령, Codex 입력 예시, 결과물 설명을 한 페이지로 확인할 수 있습니다.

> 이 도구는 법률 자문 도구가 아닙니다. Codex가 자료를 분류하고 요약하도록 돕는 작업 공간이며, 최종 판단은 반드시 변호사에게 확인해야 합니다.

## 가장 쉬운 시작 방법

1. `legal-case-helper` 폴더를 압축 해제합니다.
2. `setup-guide.html`을 더블클릭해서 브라우저로 엽니다.
3. HTML 가이드의 순서에 따라 `bootstrap.bat`을 더블클릭합니다.
4. `case/input` 폴더에 사건 자료를 넣습니다.
5. Codex App에서 `legal-case-helper` 폴더를 프로젝트로 엽니다.
6. HTML 가이드의 Codex 입력 예시를 복사해 요청합니다.
7. `case/output` 폴더에서 결과물을 확인합니다.

## HTML 가이드의 역할

`setup-guide.html`은 비개발자 사용자를 위한 원페이지 안내서입니다.

- Windows 기준 세팅 순서를 보여줍니다.
- `bootstrap.bat`, `bootstrap.ps1`, `run.sh` 실행 방법을 설명합니다.
- Codex에게 입력할 문장을 복사할 수 있게 제공합니다.
- 생성되는 결과물 7개를 설명합니다.
- E2E 테스트로 확인한 흐름을 요약합니다.

브라우저 보안 정책상 HTML 버튼으로 `.bat` 또는 `.ps1`을 직접 실행하지 않습니다.  
실제 초기화는 아래 bootstrap 파일들이 담당합니다.

## Bootstrap 파일

### Windows 기본 실행

파일 탐색기에서 아래 파일을 더블클릭합니다.

```text
bootstrap.bat
```

`bootstrap.bat`은 내부적으로 `bootstrap.ps1`을 실행합니다.

### PowerShell 직접 실행

프로젝트 폴더에서 직접 실행할 수 있습니다.

```powershell
.\bootstrap.ps1
```

실행 정책 문제로 막히면 아래 명령을 사용하세요.

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\bootstrap.ps1
```

### macOS/Linux 테스트

개발자나 테스트 사용자는 Bash로 같은 초기화를 확인할 수 있습니다.

```bash
bash run.sh
```

## Bootstrap이 만드는 구조

Bootstrap 스크립트는 필요한 폴더와 빈 템플릿을 만듭니다. 이미 있는 파일은 덮어쓰지 않습니다.

```text
case/
├── input/
│   └── 여기에_모든_자료_넣기
├── output/
│   ├── 01_자료분류.md
│   ├── 02_사건요약.md
│   ├── 03_타임라인.md
│   ├── 04_금전흐름.md
│   ├── 05_증거목록.md
│   ├── 06_변호사질문.md
│   └── 07_참고판례.md
└── memo.md
```

## 준비할 자료 예시

`case/input` 폴더에 사건과 관련된 자료를 모두 넣어주세요.

- 계약서
- 계좌이체 내역
- 입금/출금 내역
- 카카오톡 캡처
- 문자
- 이메일
- 내용증명
- 등기부등본
- 영수증
- 통화 메모
- 개인 메모

## Codex에게 입력할 예시 문장

```text
case/input 폴더에 넣은 자료를 보고 부동산/금전 분쟁 변호사 상담 준비용으로 정리해줘.

먼저 자료를 분류하고,
사건 요약, 날짜별 타임라인, 금전 흐름표, 증거 목록, 변호사에게 물어볼 질문을 case/output 폴더에 작성해줘.

법률적 결론은 단정하지 말고,
확인된 사실 / 추정 / 추가 확인 필요를 구분해줘.

모든 내용에는 가능한 한 근거 파일명을 함께 적어줘.
```

## 생성되는 결과물

- `case/output/01_자료분류.md`: 입력 자료를 유형별로 분류합니다.
- `case/output/02_사건요약.md`: 사건 배경, 당사자, 쟁점, 확인된 사실을 정리합니다.
- `case/output/03_타임라인.md`: 날짜순 사건 흐름을 표로 정리합니다.
- `case/output/04_금전흐름.md`: 지급자, 수령자, 금액, 근거자료를 정리합니다.
- `case/output/05_증거목록.md`: 쟁점별 증거와 부족한 점을 정리합니다.
- `case/output/06_변호사질문.md`: 변호사 상담 때 확인할 질문을 분류합니다.
- `case/output/07_참고판례.md`: 키워드 기반 참고 판례 후보를 정리합니다.

## 검증된 흐름

E2E 테스트에서 아래 흐름을 확인했습니다.

- 테스트 하위 디렉토리에 `git clone`
- `.\bootstrap.ps1` 실행
- `powershell -NoProfile -ExecutionPolicy Bypass -File .\bootstrap.ps1` 실행
- Git Bash로 `bash run.sh` 실행
- 샘플 사건 자료를 `case/input`에 추가
- 자연어 요청 기준으로 `case/output` 결과물 작성
- Bootstrap 재실행 시 기존 결과물 덮어쓰기 없음 확인

## 주의사항

- 이 도구는 법률 자문 도구가 아닙니다.
- 승소 가능성, 소송 전략, 법률 결론은 Codex가 단정하면 안 됩니다.
- 최종 판단과 실제 대응 방향은 변호사에게 확인해야 합니다.
- 참고 판례는 키워드 기반 후보일 뿐이며 실제 적용 가능성은 변호사 검토가 필요합니다.
- 원본 파일은 `case/input`에 보관하고 직접 수정하지 않는 것을 권장합니다.
- 개인정보와 민감자료가 포함될 수 있으므로 외부 서비스 업로드에 주의하세요.
