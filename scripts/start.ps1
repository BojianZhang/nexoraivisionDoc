# Nexoraivision Docs — 一键启动（Windows PowerShell）
# 自动检测 PM2，没装则用 Start-Process 后台运行。
#
# 用法：
#   ./scripts/start.ps1            # 启动
#   ./scripts/start.ps1 -Build     # 先 build 再启动
#   ./scripts/start.ps1 -Reload    # 零停机重载（仅 PM2 模式）

[CmdletBinding()]
param(
  [switch]$Build,
  [switch]$Reload
)

$ErrorActionPreference = 'Stop'
Set-Location (Join-Path $PSScriptRoot '..')

$AppName = 'nexoraivision-docs'
$AppHost = if ($env:HOST) { $env:HOST } else { '0.0.0.0' }
$AppPort = if ($env:PORT) { $env:PORT } else { '3000' }

# 构建
if ($Build -or -not (Test-Path '.output')) {
  Write-Host '==> pnpm install' -ForegroundColor Cyan
  pnpm install --frozen-lockfile
  Write-Host '==> pnpm build' -ForegroundColor Cyan
  pnpm build
}

if (-not (Test-Path 'logs')) { New-Item -ItemType Directory -Path 'logs' | Out-Null }

# PM2 模式
$pm2 = Get-Command pm2 -ErrorAction SilentlyContinue
if ($pm2) {
  $exists = $false
  try { pm2 describe $AppName *> $null; if ($LASTEXITCODE -eq 0) { $exists = $true } } catch {}

  if ($exists) {
    if ($Reload) {
      Write-Host "==> pm2 reload $AppName (零停机)" -ForegroundColor Cyan
      pm2 reload $AppName --update-env
    } else {
      Write-Host "==> pm2 restart $AppName" -ForegroundColor Cyan
      pm2 restart $AppName --update-env
    }
  } else {
    Write-Host '==> pm2 start ecosystem.config.cjs' -ForegroundColor Cyan
    pm2 start ecosystem.config.cjs
  }
  try { pm2 save *> $null } catch {}
  pm2 status
  exit 0
}

# 兜底：Start-Process 后台启动
Write-Host '==> PM2 未安装，使用 Start-Process 启动（推荐：npm i -g pm2 后重跑此脚本）' -ForegroundColor Yellow

$pidFile = 'app.pid'
if (Test-Path $pidFile) {
  $oldPid = Get-Content $pidFile
  $running = Get-Process -Id $oldPid -ErrorAction SilentlyContinue
  if ($running) {
    Write-Host "已在运行 (PID=$oldPid)，先停止：./scripts/stop.ps1" -ForegroundColor Yellow
    exit 1
  }
}

$env:NODE_ENV = 'production'
$env:HOST = $AppHost
$env:PORT = $AppPort

$proc = Start-Process -FilePath 'node' `
  -ArgumentList '.output/server/index.mjs' `
  -RedirectStandardOutput 'logs/out.log' `
  -RedirectStandardError  'logs/error.log' `
  -WindowStyle Hidden `
  -PassThru

$proc.Id | Out-File -Encoding ascii $pidFile
Write-Host "==> 已启动，PID=$($proc.Id)" -ForegroundColor Green
Write-Host '    日志：Get-Content logs/out.log -Wait'
Write-Host '    停止：./scripts/stop.ps1'
