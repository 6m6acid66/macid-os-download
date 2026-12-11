#!/bin/sh
set -eu

hostname="${1:-macid}"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

mkdir -p "$tmp/etc" "$tmp/etc/local.d" "$tmp/root"
printf '%s\n' "$hostname" > "$tmp/etc/hostname"
cat > "$tmp/etc/local.d/macid.start" <<'EOF'
#!/bin/sh
addgroup -S autologin 2>/dev/null || true
adduser -D -s /bin/bash macid 2>/dev/null || true
addgroup macid autologin 2>/dev/null || true
rc-update add dbus default 2>/dev/null || true
rc-update add udev default 2>/dev/null || true
rc-update add udev-trigger boot 2>/dev/null || true
EOF
chmod +x "$tmp/etc/local.d/macid.start"

tar -c -C "$tmp" . | gzip -9n > "${hostname}.apkovl.tar.gz"
