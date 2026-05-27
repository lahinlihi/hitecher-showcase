# 하이테커 서비스 소개서 - Firebase Hosting 배포 스크립트
# PowerShell에서 실행: .\deploy.ps1

$ErrorActionPreference = "Stop"

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  하이테커 서비스 소개서 배포 시작" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

Set-Location $PSScriptRoot

# 1. Firebase CLI 설치 확인
Write-Host "[1/4] Firebase CLI 확인..." -ForegroundColor Yellow
if (-not (Get-Command firebase -ErrorAction SilentlyContinue)) {
    Write-Host "  Firebase CLI 설치 중..." -ForegroundColor Gray
    npm install -g firebase-tools
}
$ver = firebase --version
Write-Host "  Firebase CLI $ver" -ForegroundColor Green

# 2. 로그인 (브라우저 열림)
Write-Host ""
Write-Host "[2/4] Google 계정 로그인 (브라우저가 열립니다)..." -ForegroundColor Yellow
firebase login

# 3. 프로젝트 생성 및 초기화
Write-Host ""
Write-Host "[3/4] Firebase 프로젝트 설정..." -ForegroundColor Yellow

if (-not (Test-Path ".firebaserc")) {
    Write-Host "  새 프로젝트 이름을 입력하세요 (영문/숫자/-만 사용, 예: hitecher-2026):" -ForegroundColor Cyan
    $projectId = Read-Host "  프로젝트 ID"

    # 프로젝트 생성
    firebase projects:create $projectId --display-name "하이테커 서비스 소개서"

    # .firebaserc 작성
    @"
{
  "projects": {
    "default": "$projectId"
  }
}
"@ | Set-Content ".firebaserc" -Encoding UTF8

    Write-Host "  프로젝트 생성 완료: $projectId" -ForegroundColor Green
} else {
    $rc = Get-Content ".firebaserc" | ConvertFrom-Json
    Write-Host "  기존 프로젝트 사용: $($rc.projects.default)" -ForegroundColor Green
}

# 4. 배포
Write-Host ""
Write-Host "[4/4] 배포 중... (용량이 크므로 수 분 소요될 수 있습니다)" -ForegroundColor Yellow
Write-Host "  파일 목록:" -ForegroundColor Gray
Write-Host "    슬라이드 이미지 35장, 동영상 6개, HTML/CSS/JS" -ForegroundColor Gray
Write-Host ""

firebase deploy --only hosting

Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "  배포 완료!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""
Write-Host "  위의 'Hosting URL' 주소를 복사하여 공유하세요." -ForegroundColor Cyan
Write-Host ""
