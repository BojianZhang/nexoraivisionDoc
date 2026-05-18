# Nexoraivision Docs — 一键停止（Windows PowerShell）

$ErrorActionPreference = 'Stop'
Set-Location (Join-Path $PSScriptRoot '..')

$AppName = 'nexoraivision-docs'

# PM2 模式
$pm2 = Get-Command pm2 -ErrorAction SilentlyContinue
if ($pm2) {
  $exists = $false
  try { pm2 describe $AppName *> $null; if ($LASTEXITCODE -eq 0) { $exists = $true } } catch {}
  if ($exists) {
    Write-Host "==> pm2 stop $AppName" -ForegroundColor Cyan
    pm2 stop $AppName
    exit 0
  }
}

# 兜底：按 PID 杀
$pidFile = 'app.pid'
if (Test-Path $pidFile) {
  $appPid = Get-Content $pidFile
  $proc = Get-Process -Id $appPid -ErrorAction SilentlyContinue
  if ($proc) {
    Write-Host "==> 停止 PID=$appPid" -ForegroundColor Cyan
    Stop-Process -Id $appPid -Force
  }
  Remove-Item $pidFile -Force
  Write-Host '==> 已停止' -ForegroundColor Green
  exit 0
}

Write-Host '未发现运行中的进程'
