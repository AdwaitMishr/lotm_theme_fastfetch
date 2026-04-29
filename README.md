<p align="center">
  <img src="art/Abyss.jpeg" width="120" />
  <img src="art/Death.jpeg" width="120" />
  <img src="art/Moon.jpeg" width="120" />
  <img src="art/Sun.jpeg" width="120" />
</p>

<h1 align="center">◬ Blasphemy Card — Fastfetch Config</h1>

<p align="center">
  <em>A Lord of Mysteries–themed <a href="https://github.com/fastfetch-cli/fastfetch">fastfetch</a> configuration with 20 unique Pathway cards.</em>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Platform-Linux%20%7C%20macOS%20%7C%20Windows-blue?style=flat-square" />
  <img src="https://img.shields.io/badge/Requires-fastfetch-red?style=flat-square" />
  <img src="https://img.shields.io/badge/License-MIT-green?style=flat-square" />
</p>

---

## ✦ What is this?

A custom **fastfetch** system-info display styled after the **Blasphemy Tablet** from *Lord of the Mysteries*. It includes:

- **Default config** (`config.jsonc`) — A clean system info card titled *"Blasphemy Card: The System"*
- **20 Pathway configs** — Each pathway (Abyss, Death, Moon, Door, etc.) gets its own ornate card with sequence rankings
- **Pathway art** — Matching tarot-style artwork for each pathway

## ✧ Preview

Running the default config:
```
                 ◬ BLASPHEMY CARD: THE SYSTEM ◬
                 ┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈
  Seq 9 󰻀 distro   ─ Arch Linux
  Seq 8  hname    ─ monke-machine
  Seq 7  uptime   ─ 3 hours, 42 mins
  Seq 6  shell    ─ zsh 5.9
  Seq 5  pkgs     ─ 1337 (pacman)
  Seq 4  mem      ─ 4.2 GiB / 16.0 GiB
  Seq 3 󰋊 disk     ─ 120 GiB / 512 GiB
  Seq 2  cpu      ─ AMD Ryzen 7 5800X
  Seq 1  kernel   ─ 6.8.1-arch1-1
  Seq 0  god      ─ The Fool (monke)
```

## ❖ Installation

### Prerequisites

Install **fastfetch** on your system first:

| Platform | Command |
|----------|---------|
| **Arch Linux** | `sudo pacman -S fastfetch` |
| **Ubuntu/Debian** | `sudo apt install fastfetch` |
| **Fedora** | `sudo dnf install fastfetch` |
| **macOS** | `brew install fastfetch` |
| **Windows (Scoop)** | `scoop install fastfetch` |
| **Windows (Choco)** | `choco install fastfetch` |

### One-line Install

#### Linux / macOS
```bash
git clone https://github.com/<YOUR_USERNAME>/blasphemy-fastfetch.git
cd blasphemy-fastfetch
chmod +x install.sh
./install.sh
```

#### Windows (Git Bash / MSYS2)
```bash
git clone https://github.com/<YOUR_USERNAME>/blasphemy-fastfetch.git
cd blasphemy-fastfetch
bash install.sh
```

### Manual Install

If you prefer to do it manually:

1. Copy `config.jsonc` to your fastfetch config directory:
   - **Linux/macOS:** `~/.config/fastfetch/config.jsonc`
   - **Windows:** `%APPDATA%/fastfetch/config.jsonc`

2. Copy the `pathways/` and `art/` folders to the same directory.

## ◈ Usage

```bash
# Run with default config (auto-detected from ~/.config/fastfetch/)
fastfetch

# Run a specific pathway card
fastfetch --config ~/.config/fastfetch/pathways/Abyss.jsonc
fastfetch --config ~/.config/fastfetch/pathways/Death.jsonc
fastfetch --config ~/.config/fastfetch/pathways/Moon.jsonc
```

### Available Pathways

| Pathway | Sequence 0 (True God) |
|---------|----------------------|
| Abyss | Abyss |
| BlackEmperor | Black Emperor |
| Chained | Chained |
| Darkness | Darkness |
| Death | Death |
| Demoness | Demoness |
| Door | Door |
| Error | Error |
| HangedMan | Hanged Man |
| Hermit | Hermit |
| Moon | Moon |
| Mother | Mother |
| Paragon | Paragon |
| RedPriest | Red Priest |
| Sun | Sun |
| TwilightGiant | Twilight Giant |
| Tyrant | Tyrant |
| Visionary | Visionary |
| WheelofFortune | Wheel of Fortune |
| WhiteTower | White Tower |

## ‡ Customization

- Edit `config.jsonc` to change the default system info layout
- Edit any `pathways/*.jsonc` to tweak pathway cards
- Replace images in `art/` with your own (keep the same filenames)
- Change `"Seq 0  god"` value in `config.jsonc` to set your own Beyonder name

## 📁 Project Structure

```
blasphemy-fastfetch/
├── config.jsonc          # Default fastfetch config
├── install.sh            # Cross-platform installer
├── pathways/             # 20 pathway-themed configs
│   ├── Abyss.jsonc
│   ├── Death.jsonc
│   ├── Moon.jsonc
│   └── ... (17 more)
├── art/                  # Pathway artwork
│   ├── Abyss.jpeg
│   ├── Death.jpeg
│   └── ... (18 more)
├── LICENSE
└── README.md
```

## 📜 License

MIT — do whatever you want, just don't anger the Outer Deities.

---

<p align="center">
  <em>"Everyone will become a Beyonder."</em><br/>
  <strong>— Klein Moretti, The Fool</strong>
</p>
