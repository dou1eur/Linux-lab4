#!/usr/bin/env bash
set -euo pipefail

HTML_DIR="/opt/lab4-service/html"

cat > "$HTML_DIR/index.html" <<EOF
<!DOCTYPE html>
<html>
<head>
    <title>Lab4 Service</title>
</head>
<body>
    <h1>Lab4</h1>
    <p>Student: yakovleva</p>
    <p>Service is running!</p>
</body>
</html>
EOF

cd "$HTML_DIR"
exec python3 -m http.server 8000
