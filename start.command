#!/usr/bin/env bash
set -euo pipefail

DIR="$(cd "$(dirname "$0")" && pwd)"
PORT=8765

# 如果 8765 端口未占用则启动本地静态服务
if ! lsof -iTCP:${PORT} -sTCP:LISTEN -t >/dev/null 2>&1; then
  echo "正在启动本地提词器服务: http://127.0.0.1:${PORT}"
  python3 -m http.server "${PORT}" --bind 127.0.0.1 --directory "${DIR}" >/tmp/speech_teleprompter.log 2>&1 &
  sleep 1
else
  echo "服务已在运行: http://127.0.0.1:${PORT}"
fi

# 优先使用 Google Chrome 打开（Web Speech API 支持最稳定）
if [ -d "/Applications/Google Chrome.app" ]; then
  open -a "Google Chrome" "http://127.0.0.1:${PORT}"
else
  open "http://127.0.0.1:${PORT}"
fi
