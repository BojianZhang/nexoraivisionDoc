#!/usr/bin/env bash
# Nexoraivision Docs — 一键停止（Linux / macOS）

set -e

cd "$(dirname "$0")/.."

APP_NAME="nexoraivision-docs"

# PM2 模式
if command -v pm2 >/dev/null 2>&1 && pm2 describe "$APP_NAME" >/dev/null 2>&1; then
  echo "==> pm2 stop $APP_NAME"
  pm2 stop "$APP_NAME"
  exit 0
fi

# nohup 兜底
if [ -f app.pid ]; then
  PID="$(cat app.pid)"
  if kill -0 "$PID" 2>/dev/null; then
    echo "==> 停止 PID=$PID"
    kill "$PID"
    sleep 1
    kill -0 "$PID" 2>/dev/null && kill -9 "$PID" 2>/dev/null || true
  fi
  rm -f app.pid
  echo "==> 已停止"
  exit 0
fi

echo "未发现运行中的进程"
