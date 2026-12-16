#!/usr/bin/env bash
cd "$(dirname "$0")"
PORT=8765
if command -v python3 >/dev/null 2>&1; then
  echo "Starting SkyTrace on http://127.0.0.1:${PORT}/index.html ..."
  (sleep 1 && (command -v open >/dev/null && open "http://127.0.0.1:${PORT}/index.html" || xdg-open "http://127.0.0.1:${PORT}/index.html" 2>/dev/null || true)) &
  python3 -m http.server "${PORT}" --bind 127.0.0.1
else
  echo "python3 not found. Opening index.html directly..."
  command -v open >/dev/null && open "index.html" || xdg-open "index.html"
fi
