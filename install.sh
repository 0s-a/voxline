#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WP_DIR="$HOME/.config/wireplumber/wireplumber.conf.d"
PW_DIR="$HOME/.config/pipewire/pipewire.conf.d"
BIN_DIR="$HOME/.local/bin"

NO_RESTART=0
UNINSTALL=0

for arg in "$@"; do
  case "$arg" in
    --no-restart) NO_RESTART=1 ;;
    --uninstall)  UNINSTALL=1 ;;
    -h|--help)
      echo "Usage: ./install.sh [--no-restart] [--uninstall]"
      exit 0
      ;;
    *)
      echo "Unknown option: $arg"
      echo "Usage: ./install.sh [--no-restart] [--uninstall]"
      exit 1
      ;;
  esac
done

if [ "$UNINSTALL" = "1" ]; then
  echo "Removing voxline symlinks and configs..."
  rm -f "$BIN_DIR/voxline" "$BIN_DIR/voxline-cli" "$BIN_DIR/voice-call" "$BIN_DIR/voice-tui"
  rm -f "$WP_DIR/51-bluez-hfp.conf" "$PW_DIR/60-mic-mono-fix.conf"
  if [ "$NO_RESTART" = "0" ]; then
    systemctl --user restart pipewire pipewire-pulse wireplumber || true
  fi
  echo "Uninstalled."
  exit 0
fi

echo "=== Checking dependencies ==="
MISSING=0
for cmd in python3 easyeffects dconf pw-cat pw-record pw-loopback pw-link pactl amixer bluetoothctl; do
  if command -v "$cmd" >/dev/null 2>&1; then
    printf "  [OK]   %s\n" "$cmd"
  else
    printf "  [MISS] %s\n" "$cmd"
    MISSING=1
  fi
done
if command -v ffmpeg >/dev/null 2>&1; then
  printf "  [OK]   ffmpeg (optional: auto-merge recordings)\n"
else
  printf "  [WARN] ffmpeg not found (optional: dual-track merge disabled)\n"
fi
if [ "$MISSING" = "1" ]; then
  echo "Warning: some required tools are missing. Install them before running voxline."
fi

echo ""
echo "=== Installing WirePlumber & PipeWire configs ==="
mkdir -p "$WP_DIR" "$PW_DIR"
cp "$SCRIPT_DIR/config/51-bluez-hfp.conf" "$WP_DIR/"
cp "$SCRIPT_DIR/config/60-mic-mono-fix.conf" "$PW_DIR/"

echo "=== Symlinking binaries to $BIN_DIR ==="
mkdir -p "$BIN_DIR"
chmod +x "$SCRIPT_DIR/bin/voxline" "$SCRIPT_DIR/bin/voxline-cli"
rm -f "$BIN_DIR/voice-call" "$BIN_DIR/voice-tui"
ln -sfn "$SCRIPT_DIR/bin/voxline" "$BIN_DIR/voxline"
ln -sfn "$SCRIPT_DIR/bin/voxline-cli" "$BIN_DIR/voxline-cli"

case ":$PATH:" in
  *":$BIN_DIR:"*) ;;
  *) echo "Note: add $BIN_DIR to your PATH (e.g. export PATH=\"\$HOME/.local/bin:\$PATH\")." ;;
esac

if [ "$NO_RESTART" = "0" ]; then
  echo "=== Reloading PipeWire and WirePlumber ==="
  systemctl --user restart pipewire pipewire-pulse wireplumber || true
else
  echo "=== Skipping PipeWire/WirePlumber restart (--no-restart) ==="
fi

echo ""
echo "Done! Next steps:"
echo "  1) Enable Bluetooth (if not active):  sudo systemctl enable --now bluetooth"
echo "  2) Check your setup:                  voxline-cli doctor"
echo "  3) Launch studio console:             voxline"
