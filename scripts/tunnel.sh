#!/usr/bin/env sh
set -eu

PORT="${PORT:-3000}"

if command -v cloudflared >/dev/null 2>&1; then
  cloudflared tunnel --url "http://localhost:$PORT"
elif command -v ngrok >/dev/null 2>&1; then
  ngrok http "$PORT"
else
  echo "Install cloudflared or ngrok to start a tunnel."
  exit 1
fi

