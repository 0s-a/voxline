# Changelog

All notable changes to **voxline** are documented in this file.

## [1.0.0] - 2026-12-25

### Added
- Full-screen responsive studio TUI (`voxline`) fitting `80×24` natively and scaling edge-to-edge on any terminal size.
- Non-blocking engine with background `dconf` write queue, async Bluetooth polling, and background `ffmpeg` dual-track recording merge.
- Dual `16×8` shaded pixel-art avatars with 3-tier lip-sync, natural eye blink, animated radio waves, caller headset, and `[MUTED]` state.
- Color-zoned VU meters (green/yellow/red) with ballistic smoothing, peak-hold ticks, clip latch, and live scrolling `TX`/`RX` waveform strips.
- **Noise Gate (`[g]`)** and always-on **Brickwall Limiter (`-1.0 dB`)** in EasyEffects DSP chain.
- **3-second Voice Self-Test (`[t]`)** recording and instant playback before placing a call.
- **Custom Preset Persistence (`[s]`)** saving tuned parameters to `~/.config/voxline/presets.json`.
- **In-TUI Recordings Browser (`[p]`)** to list and play saved calls in `~/Calls/`.
- **Bluetooth Device Picker (`[c]`)** when multiple paired devices are present.
- **Soundboard (`F1–F4`)** playing clips from `~/.config/voxline/sounds/`.
- **`voxline-cli note [mode] [sec]`** to record WhatsApp/Telegram-ready `OGG Opus` voice notes.
- **`voxline-cli doctor`** & **`--version`** flag.
- GitHub Actions CI workflow (`.github/workflows/ci.yml`), MIT `LICENSE`, authentic SVG preview (`assets/preview.svg`), and bilingual `README.md`.
