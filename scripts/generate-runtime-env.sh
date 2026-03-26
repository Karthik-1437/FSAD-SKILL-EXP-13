#!/usr/bin/env bash
# Generate env.js from environment variables (Linux/macOS)
# Usage: API_URL=http://backend:8080 ./generate-runtime-env.sh
OUT=env.js
cat > $OUT <<EOF
window._env_ = {
EOF
# expecting variables like API_URL, OTHER_VAR
for var in "$@"; do
  # not used; prefer reading from env
  :
done
# Write known vars; add more as needed
if [ -n "$API_URL" ]; then
  echo "  API_URL: \"$API_URL\"," >> $OUT
fi
if [ -n "$OTHER_VAR" ]; then
  echo "  OTHER_VAR: \"$OTHER_VAR\"," >> $OUT
fi
cat >> $OUT <<EOF
}
EOF

echo "Generated $OUT"
