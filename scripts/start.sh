#!/usr/bin/env bash
# Nexoraivision Docs — 一键启动（Linux / macOS）
# 自动检测 PM2，没装则用 nohup 兜底。
#
# 用法：
#   bash scripts/start.sh           # 启动
#   bash scripts/start.sh --build   # 先 build 再启动
#   bash scripts/start.sh --reload  # 零停机重载（仅 PM2 模式）

set -e

cd "$(dirname "$0")/.."

APP_NAME="nexoraivision-docs"
HOST="${HOST:-0.0.0.0}"
PORT="${PORT:-3000}"

# 解析参数
DO_BUILD=0
DO_RELOAD=0
for arg in "$@"; do
  case "$arg" in
    --build)  DO_BUILD=1 ;;
    --reload) DO_RELOAD=1 ;;
    -h|--help)
      grep '^#' "$0" | sed 's/^# \{0,1\}//'
      exit 0
      ;;
  esac
done

# 构建
if [ "$DO_BUILD" = "1" ] || [ ! -d ".output" ]; then
  echo "==> pnpm install"
  pnpm install --frozen-lockfile
  echo "==> pnpm build"
  pnpm build
fi

mkdir -p logs

# PM2 模式
if command -v pm2 >/dev/null 2>&1; then
  if pm2 describe "$APP_NAME" >/dev/null 2>&1; then
    if [ "$DO_RELOAD" = "1" ]; then
      echo "==> pm2 reload $APP_NAME (零停机)"
      pm2 reload "$APP_NAME" --update-env
    else
      echo "==> pm2 restart $APP_NAME"
      pm2 restart "$APP_NAME" --update-env
    fi
  else
    echo "==> pm2 start ecosystem.config.cjs"
    pm2 start ecosystem.config.cjs
  fi
  pm2 save >/dev/null 2>&1 || true
  pm2 status
  exit 0
fi

# nohup 兜底
echo "==> PM2 未安装，使用 nohup 启动（推荐：npm i -g pm2 后重跑此脚本）"
if [ -f app.pid ] && kill -0 "$(cat app.pid)" 2>/dev/null; then
  echo "已在运行 (PID=$(cat app.pid))，先停止：bash scripts/stop.sh"
  exit 1
fi

HOST="$HOST" PORT="$PORT" NODE_ENV=production \
  nohup node .output/server/index.mjs > logs/out.log 2> logs/error.log &
echo $! > app.pid
echo "==> 已启动，PID=$(cat app.pid)"
echo "    日志：tail -f logs/out.log logs/error.log"
echo "    停止：bash scripts/stop.sh"
