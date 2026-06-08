#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

ensure_dir() {
  mkdir -p "$ROOT/$1"
}

create_file_if_missing() {
  local relative_path="$1"
  local target="$ROOT/$relative_path"

  if [ ! -e "$target" ]; then
    mkdir -p "$(dirname "$target")"
    cat > "$target"
  else
    cat > /dev/null
  fi
}

ensure_dir "case/input"
ensure_dir "case/output"
ensure_dir "skills/legal-case-simple"

create_file_if_missing "case/input/여기에_모든_자료_넣기" <<'EOF'
이 폴더에 계약서, 계좌이체 내역, 카카오톡 캡처, 문자, 내용증명, 메모 등 사건 관련 자료를 넣으세요.
EOF

create_file_if_missing "case/memo.md" <<'EOF'
# 사건 메모

## 사건을 한 문장으로 설명

## 내가 원하는 결과

## 상대방 주장

## 내가 가진 자료

## 아직 없는 자료

## 변호사에게 꼭 묻고 싶은 것
EOF

create_file_if_missing "case/output/01_자료분류.md" <<'EOF'
# 01. 자료 분류

| 분류 | 파일명 | 내용 요약 | 관련 날짜 | 관련 금액 | 확인상태 | 비고 |
|---|---|---|---|---:|---|---|
| 계약서 |  |  |  |  | 추가 확인 필요 |  |
| 계좌이체/입금/출금 내역 |  |  |  |  | 추가 확인 필요 |  |
| 문자/카카오톡/이메일 |  |  |  |  | 추가 확인 필요 |  |
| 녹취록/통화 메모 |  |  |  |  | 추가 확인 필요 |  |
| 내용증명 |  |  |  |  | 추가 확인 필요 |  |
| 등기부등본/부동산 관련 문서 |  |  |  |  | 추가 확인 필요 |  |
| 영수증/세금계산서 |  |  |  |  | 추가 확인 필요 |  |
| 개인 메모 |  |  |  |  | 추가 확인 필요 |  |
| 기타 |  |  |  |  | 추가 확인 필요 |  |
EOF

create_file_if_missing "case/output/02_사건요약.md" <<'EOF'
# 02. 사건 요약

## 한 줄 요약

## 사건 배경

## 주요 당사자

| 구분 | 이름/명칭 | 역할 | 비고 |
|---|---|---|---|
|  |  |  |  |

## 핵심 쟁점

## 현재까지 확인된 사실

## 추정되는 내용

## 추가 확인 필요 사항
EOF

create_file_if_missing "case/output/03_타임라인.md" <<'EOF'
# 03. 타임라인

| 날짜 | 사건 | 관련자 | 금액 | 근거자료 | 확인상태 |
|---|---|---|---:|---|---|
|  |  |  |  |  | 추가 확인 필요 |
EOF

create_file_if_missing "case/output/04_금전흐름.md" <<'EOF'
# 04. 금전 흐름

| 날짜 | 지급자 | 수령자 | 금액 | 명목 | 근거자료 | 확인상태 | 비고 |
|---|---|---|---:|---|---|---|---|
|  |  |  |  |  |  | 추가 확인 필요 |  |
EOF

create_file_if_missing "case/output/05_증거목록.md" <<'EOF'
# 05. 증거 목록

| 쟁점 | 주장/사실 | 관련 증거 | 파일명 | 증거의 의미 | 부족한 점 | 변호사 확인 질문 |
|---|---|---|---|---|---|---|
|  |  |  |  |  |  |  |
EOF

create_file_if_missing "case/output/06_변호사질문.md" <<'EOF'
# 06. 변호사 질문

## 사실관계 확인 질문

- 

## 금전 청구 관련 질문

- 

## 증거 관련 질문

- 

## 절차 관련 질문

- 

## 리스크 관련 질문

- 

## 추가 준비자료 질문

- 
EOF

create_file_if_missing "case/output/07_참고판례.md" <<'EOF'
# 07. 참고 판례

> 주의: 아래 판례/법령 정보는 키워드 기반 참고 후보입니다. 실제 사건에 적용 가능한지는 반드시 변호사에게 확인해야 합니다.

| 검색 키워드 | 판례명/자료명 | 사건번호 | 선고일자 | 출처 | 참고 이유 | 변호사 확인 필요사항 |
|---|---|---|---|---|---|---|
|  |  |  |  |  |  |  |
EOF

echo "세팅 완료."
echo "1. case/input 폴더에 사건 관련 자료를 넣으세요."
echo "2. Codex CLI 또는 Codex App에서 legal-case-helper 폴더를 프로젝트로 여세요."
echo "3. \"case/input 폴더의 자료를 보고 변호사 상담 준비용으로 정리해줘.\" 라고 입력하세요."
echo "4. 결과는 case/output 폴더에서 확인하세요."
