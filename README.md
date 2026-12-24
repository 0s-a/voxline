# voxline

**Real-time Bluetooth HFP voice-changer console (TUI + CLI) for Linux phone calls — no root, no cables.**

[![License: MIT](https://img.shields.io/badge/License-MIT-a6e3a1.svg)](LICENSE)
[![Release: v1.0.0](https://img.shields.io/badge/Release-v1.0.0-cba6f7.svg)](https://github.com/0s-a/voxline/releases/tag/v1.0.0)
[![Platform: Linux](https://img.shields.io/badge/Platform-Linux%20%7C%20PipeWire-74c7ec.svg)](#requirements)
[![UI: Python curses](https://img.shields.io/badge/UI-Python%20curses-f9e2af.svg)](#usage)

![voxline studio console preview](assets/preview.svg)

---

[English](#english) • [العربية](#العربية)

---

<a id="english"></a>

## English

`voxline` turns your Linux PC into a live **Bluetooth Hands-Free (`HFP-HF`)** audio bridge for any Android or iPhone. Route **cellular SIM, WhatsApp, or Telegram calls** through **PipeWire + EasyEffects** and change your voice live from a full-screen terminal studio console.

### Highlights

- **Full-screen responsive TUI (`voxline`)** — fits `80×24` natively and expands edge-to-edge on any terminal size.
- **Non-blocking engine** — background `dconf` write queue, async Bluetooth polling, and background `ffmpeg` call merging.
- **Dual reactive pixel-art avatars** (`16×8`) with 3-tier lip-sync, natural eye-blink, animated radio waves, caller headset, and `[MUTED]` overlay.
- **Studio VU meters** with green/yellow/red zoning, ballistic smoothing, peak-hold ticks, clip latch, and live `TX`/`RX` scrolling waveforms.
- **Live Signal Chain strip** (`MIC ─► RNN ─► PIT ─► CMP ─► RAD ─► ROOM ─► BT`) reflecting bypassed/active effects in real time.
- **12 voice presets** (`1–9`, `0`, `[`/`]`), live `Pitch` (`-12..+12 st`) & `Gain` (`-6..+10 dB`) faders, independent `Reverb` / `Radio` / `RNNoise` / `Monitor` toggles.
- **Instant `[SPACE]` Mic Mute** (safely restores unmuted state on exit) & dual-track call recording auto-merged to `~/Calls/`.
- **Fast CLI (`voxline-cli`)** with auto Bluetooth MAC detection, `doctor` health check, and `PHONE_MAC` env override.

### Requirements

- **OS / Audio:** Linux with `PipeWire`, `WirePlumber`, and `pipewire-pulse`
- **Bluetooth:** `bluez`, `libspa-0.2-bluetooth`
- **CLI tools:** `python3`, `easyeffects`, `dconf`, `pw-cat`, `pw-record`, `pw-loopback`, `pw-link`, `pactl`, `amixer`, `bluetoothctl`
- **LV2 plugins:** `lsp-plugins-lv2`, `mda-lv2`, `zam-plugins`, `librubberband2`, `libsoundtouch1`
- **Optional:** `ffmpeg` (auto-merges dual-track call recordings)
- **Terminal:** UTF-8 + ANSI colors (`72×22` minimum, `80×24+` recommended)

### Quick Install

```bash
git clone https://github.com/0s-a/voxline.git
cd voxline
chmod +x install.sh
./install.sh
sudo systemctl enable --now bluetooth
voxline-cli doctor
```

> Use `./install.sh --no-restart` to skip restarting PipeWire/WirePlumber, or `./install.sh --uninstall` to remove symlinks and config files.

### Usage

```bash
voxline                 # Launch full-screen interactive console
voxline-cli list        # Show CLI presets (1–7)
voxline-cli doctor      # Check dependencies, services & audio nodes
voxline-cli 1           # Activate 'boss' mode & auto-route live calls
voxline-cli 2 --record  # Activate 'deep' mode & record/merge both tracks
voxline-cli 4 --only    # Switch mode immediately during an active call
voxline-cli note 1 10   # Record 10s WhatsApp/Telegram OGG Opus voice note
voxline-cli version     # Show installed version
PHONE_MAC="AA:BB:..." voxline-cli 1  # Optional explicit phone MAC
```

| Key | Action |
|---|---|
| `1–9`, `0` / `[` `]` | Jump to or cycle all 12 voice presets |
| `←` / `→` (`-` / `+`) | Live Pitch (`-12.0` to `+12.0 st`) |
| `↑` / `↓` | Live Output Gain (`-6.0` to `+10.0 dB`) |
| `z` / `s` | Reset to factory defaults / Save custom preset (`~/.config/voxline/presets.json`) |
| `SPACE` | Instant mic Mute (auto-restored on exit) |
| `v` | Cycle Reverb (`OFF` → `ROOM` → `HALL` → `CAVE`) |
| `f` / `n` / `g` / `m` | Toggle Radio / RNNoise / Noise Gate / Live Monitor |
| `t` | 3-second voice self-test (records & plays back) |
| `r` / `p` | Record dual-track (`~/Calls/`) / Browse & play recordings |
| `F1–F4` | Soundboard clips (`~/.config/voxline/sounds/`) |
| `c` | Bluetooth device picker / reconnect (`audio-gateway`) |
| `?` / `h` | Open full keyboard shortcut overlay |
| `q` | Clean quit |

### Project Structure

```text
voxline/
├── assets/preview.svg           # Authentic SVG terminal preview
├── bin/
│   ├── voxline                  # Full-screen Python curses console (v4)
│   └── voxline-cli              # Fast Bash CLI + doctor + recording
├── config/
│   ├── 51-bluez-hfp.conf        # WirePlumber HFP-HF + CVSD 8kHz config
│   └── 60-mic-mono-fix.conf     # Mono FL-only capture (fixes phase cancel)
├── install.sh                   # Dependency check + config copy + symlinks
├── LICENSE                      # MIT License
└── README.md
```

### Signal Path

```mermaid
flowchart LR
  MIC["Laptop Mic (ALC236)"] -->|FL only — fix phase invert| FIXED["mic_fixed_mono"]
  FIXED --> EE["EasyEffects (RNNoise / Pitch / Filter / Comp / Reverb)"]
  EE --> SRC["easyeffects_source"]
  SRC -->|Bluetooth HFP / CVSD 8kHz| PHONE["Phone"]
  PHONE -->|Caller audio| SPK["Speakers / Headphones"]
```

---

<a id="العربية"></a>

## العربية

**`voxline`** أداة عملية تحوّل جهاز Linux الخاص بك إلى **جسر صوتي بلوتوث (`HFP-HF`)** يتيح لك تغيير صوتك لحظياً أثناء **المكالمات الهاتفية العادية (SIM) ومكالمات واتساب وتليجرام** على أي هاتف أندرويد أو آيفون **بدون روت وبدون كابلات**، عبر **`PipeWire`** و**`EasyEffects`**.

### أبرز المميزات
- **واجهة طرفية كاملة (`voxline`):** تعمل على المقاس القياسي `80×24` وتتوسع تلقائياً لملء أي شاشة.
- **معمارية غير حاجزة:** معالجة خلفية لـ `dconf`، مراقبة البلوتوث والمكالمات، ودمج التسجيلات عبر `ffmpeg`.
- **شخصيات بكسلات تفاعلية (`16×8`)** مع مزامنة شفاه من 3 مستويات، رمش تلقائي، موجات راديو متحركة، وحالة كتم (`[MUTED]`).
- **عدادات VU احترافية** (أخضر/أصفر/أحمر) مع مؤشر `Peak-Hold` وتثبيت `CLIP!` وموجات `TX`/`RX` متحركة.
- **12 وضعاً صوتياً**، تحكم حيّ في `Pitch` و`Gain`، أزرار مستقلة لـ `Reverb` / `Radio` / `RNNoise` / `Monitor`، **كتم فوري بـ `SPACE`**، وتسجيل مزدوج المسار يُدمج تلقائياً في `~/Calls/`.
- **أداة سطر أوامر سريعة (`voxline-cli`)** مع اكتشاف تلقائي للهاتف وأمر الفحص `voxline-cli doctor`.

### التثبيت والتشغيل السريع

```bash
git clone https://github.com/0s-a/voxline.git
cd voxline
chmod +x install.sh
./install.sh
sudo systemctl enable --now bluetooth
voxline-cli doctor
voxline
```

### المشاكل التقنية التي تم حلّها

| المشكلة | السبب الفعلي | الحل |
|---|---|---|
| الهاتف يرتبط لكن لا يظهر كبطاقة صوت | خدمة `bluetooth` متوقفة / `hfp_hf` غير مفعّل | تفعيل `bluetooth.service` + `config/51-bluez-hfp.conf` |
| المتصل يسمع صمتاً رغم وجود المكالمة | شريحة **Realtek `0bda:c024`** غير مستقرة مع `mSBC` على Linux | تعطيل `mSBC` (`bluez5.enable-msbc = false`) لاستخدام `CVSD 8kHz` |
| صوت ضعيف جداً (`RMS=15.5`) مع ضجيج | **عكس قطبية (Phase Inversion)** بين `L` و`R` في `ALC236` (`L = -R`) | إنشاء `config/60-mic-mono-fix.conf` لالتقاط `FL` فقط (`RMS=662.7`) |
| تشويش عند رفع الكسب | تضخيم عالٍ (`Boost=3`, `Capture=63`) | ضبط `Internal Mic Boost = 1` و`Capture = 55` |
| نسيان مسار الميكروفون في المكالمة | `WirePlumber` يحتفظ بآخر مصدر مستخدم | توجيه تلقائي إلى `easyeffects_source` في `voxline` و`voxline-cli` |

### رسائل واتساب الصوتية
- **WhatsApp Web:** يعمل مباشرة بصوتك المعدّل بجودة `48kHz` لأن `easyeffects_source` هو الميكروفون الافتراضي للكمبيوتر.
- **أندرويد:** تطبيق واتساب يستخدم غالباً المايك الداخلي للرسائل الصوتية، ويوجه البلوتوث للمكالمات فقط.

---

## License

Released under the [MIT License](LICENSE).
