#!/bin/bash
# Boot the Express dev server in the background so Modal's tunnel resolves on port 3000.
# Bind to 0.0.0.0 (not 127.0.0.1) so Modal can forward.

set +e  # don't fail the whole sandbox boot if the server can't start — let the preview pane show the issue
HOST=0.0.0.0 PORT=3000 nohup npm run start > /tmp/dev-server.log 2>&1 &
DEV_PID=$!

# Wait up to 25s for the server to bind on port 3000
for i in $(seq 1 25); do
  if curl -sf http://localhost:3000/ >/dev/null 2>&1; then
    echo "dev server ready on port 3000 (pid=$DEV_PID)"
    exit 0
  fi
  sleep 1
done

echo "dev server did not respond on port 3000 within 25s — check /tmp/dev-server.log inside the sandbox"
exit 0
