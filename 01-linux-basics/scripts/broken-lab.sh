#!/usr/bin/env bash
# সেশন ৯-এর মিনি প্রজেক্ট: শুধু ল্যাব VM-এ চালাবে।
# ব্যবহার: sudo bash broken-lab.sh break | clean
set -euo pipefail

SITE=/etc/nginx/sites-available/broken-lab
LINK=/etc/nginx/sites-enabled/broken-lab
WEB=/var/www/broken-lab
APP=/opt/labapp
UNIT=/etc/systemd/system/labapp.service

[ "$(id -u)" -eq 0 ] || { echo "sudo দিয়ে চালাও" >&2; exit 1; }

case "${1:-}" in
  break)
    command -v nginx >/dev/null || { echo "আগে nginx ইনস্টল করো: sudo apt install -y nginx" >&2; exit 1; }
    systemctl stop nginx labapp 2>/dev/null || true
    systemctl disable labapp 2>/dev/null || true

    mkdir -p "$WEB" "$APP/app-root"
    echo "Static site OK" > "$WEB/index.html"
    echo "App OK" > "$APP/app-root/index.html"
    chmod 755 "$APP" "$APP/app-root"
    chmod 644 "$WEB/index.html" "$APP/app-root/index.html"
    chmod 700 "$WEB"

    cat > "$UNIT" <<'EOF'
[Unit]
Description=Lab demo app
After=network.target

[Service]
User=www-data
WorkingDirectory=/opt/labapp/app-root
ExecStart=/usr/bin/python33 -m http.server 5000 --bind 127.0.0.1
Restart=on-failure

[Install]
WantedBy=multi-user.target
EOF

    cat > "$SITE" <<'EOF'
server {
    listen 8080
    root /var/www/broken-lab;
    index index.html;

    location /app/ {
        proxy_pass http://127.0.0.1:5001/;
    }
}
EOF
    ln -sf "$SITE" "$LINK"
    systemctl daemon-reload 2>/dev/null || true
    echo "সার্ভার নষ্ট করা হয়েছে। এবার ঠিক করো।"
    ;;
  clean)
    systemctl disable --now labapp 2>/dev/null || true
    rm -f "$LINK" "$SITE" "$UNIT"
    rm -rf "$WEB" "$APP"
    systemctl daemon-reload 2>/dev/null || true
    if nginx -t >/dev/null 2>&1; then systemctl restart nginx 2>/dev/null || true; fi
    echo "পরিষ্কার হয়েছে।"
    ;;
  *)
    echo "ব্যবহার: sudo bash $0 break|clean" >&2
    exit 1
    ;;
esac
