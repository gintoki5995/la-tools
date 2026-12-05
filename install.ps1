# Cai bo cong cu Facebook cho Javis. Chay mot dong trong PowerShell:
#   irm https://raw.githubusercontent.com/gintoki5995/la-tools/main/install.ps1 | iex
# Hoac dua luon ma ban quyen (khoi phai go khi no hoi):
#   & ([scriptblock]::Create((irm https://raw.githubusercontent.com/gintoki5995/la-tools/main/install.ps1))) -Ma LA-XXXX-XXXX-XXXX
param(
  [string]$Ma = "",
  [string]$ThuMuc = "$env:LOCALAPPDATA\Programs\la-tools"
)

$ErrorActionPreference = "Stop"
$kho = "gintoki5995/la-tools"

Write-Host "Cai bo cong cu Facebook cho Javis" -ForegroundColor Cyan

# 1. Javis can Claude Code de chay. Khong co thi bao roi dung, dung tu cai ho.
if (-not (Get-Command claude -ErrorAction SilentlyContinue)) {
  Write-Host "Chua co Claude Code tren may (lenh 'claude' khong chay duoc)." -ForegroundColor Yellow
  Write-Host "Cai Javis truoc: https://git.javisos.com - roi dang nhap: claude auth login --claudeai"
  return
}

# 2. Tai ban moi nhat tu Releases.
New-Item -ItemType Directory -Force -Path $ThuMuc | Out-Null
$dich = Join-Path $ThuMuc "la-tools.exe"
$url = "https://github.com/$kho/releases/latest/download/la-tools.exe"
Write-Host "Dang tai la-tools.exe (khoang 59 MB)..."
Invoke-WebRequest -Uri $url -OutFile $dich -UseBasicParsing
Write-Host "Da tai ve: $dich" -ForegroundColor Green

# 3. Cai: luu ma ban quyen, chep ky nang cho Javis, noi vao Javis.
if (-not $Ma) { $Ma = Read-Host "Dan ma ban quyen (LA-XXXX-XXXX-XXXX)" }
& $dich --cai-dat --ma $Ma

Write-Host ""
Write-Host "Kiem tra: claude mcp list  (phai thay la-tools ... Connected)" -ForegroundColor Cyan
Write-Host "Roi mo Javis va noi: 'xem ban quyen cua toi'"
