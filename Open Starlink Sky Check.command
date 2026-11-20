#!/bin/bash
# Double-click to open Starlink Sky Check.
# The 3D globe's helper scripts will not load from a page opened as a file, so this
# serves the folder on this Mac only (127.0.0.1) and opens it in the browser.
# Close this Terminal window to stop it.
cd "$(dirname "$0")" || exit 1
PORT=8765
while lsof -nP -iTCP:"$PORT" -sTCP:LISTEN >/dev/null 2>&1; do PORT=$((PORT + 1)); done
URL="http://127.0.0.1:$PORT/index.html"
(sleep 1; open -a "Google Chrome" "$URL" 2>/dev/null || open "$URL") &
echo "Starlink Sky Check is running at $URL"
echo "Close this window to stop it."
exec python3 -m http.server "$PORT" --bind 127.0.0.1
