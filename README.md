<div align="center">

<img src="assets/logo.svg" alt="LUME Logo" width="180"/>

# LUME

**Lightweight User Media Experience**

An open-source operating system that turns a Raspberry Pi 4 into a living-room media center.

[![License: GPL v3+](https://img.shields.io/badge/License-GPLv3%2B-blue.svg)](LICENSE)
[![Platform](https://img.shields.io/badge/platform-Raspberry%20Pi%204-red.svg)](#)
[![Build](https://github.com/Copper-Gio/lume-os/actions/workflows/build.yml/badge.svg)](https://github.com/Copper-Gio/lume-os/actions/workflows/build.yml)

[⬇️ Download image](https://github.com/Copper-Gio/lume-os/releases/latest) · [📖 Docs](docs/) · [🐛 Report an issue](https://github.com/Copper-Gio/lume-os/issues)

</div>

---

## 🎬 What is LUME?

LUME is a minimal, optimized operating system that turns a Raspberry Pi 4 into a media center. It boots straight into a TV-friendly interface, is controlled with your TV remote (HDMI-CEC), and updates itself automatically.

### ✨ Highlights

- 🎯 **Appliance experience**: power on and it just works — no technical setup
- 📺 **HDMI-CEC**: control everything with your TV remote
- 🔄 **Automatic updates** with rollback
- 🎨 **Couch-friendly UI**: Plasma Bigscreen
- 🔒 **Open source** (GPL v3), no vendor lock-in

## 🚀 Installation

Requirements: Raspberry Pi 4 (2GB+), 16GB+ microSD, network, HDMI TV.

1. **Download** the latest image from [Releases](https://github.com/Copper-Gio/lume-os/releases/latest)
2. **Flash** it to the microSD with [Raspberry Pi Imager](https://www.raspberrypi.com/software/)
3. **Boot** and follow the guided setup

Details in [docs/INSTALL.md](docs/INSTALL.md).

## 🎮 First boot

On first boot LUME walks you through a simple setup:

1. Choose language and timezone
2. Connect to Wi-Fi
3. Enter your Jellyfin server address
4. Done!

## 🛠️ For tinkerers

Want to customize or contribute? Great!

```bash
git clone https://github.com/Copper-Gio/lume-os.git
cd lume-os
nix build .#nixosConfigurations.raspberrypi.config.system.build.toplevel
```

See [CONTRIBUTING.md](CONTRIBUTING.md) to fork, build and ship your own version.

## 📦 Stack

- **Base**: NixOS (flakes)
- **Desktop**: Plasma Bigscreen
- **Media**: Moonfin (Flatpak)
- **Store**: Bazaar + Warehouse + Flatseal (Flatpak)
- **Audio**: PipeWire (HDMI / jack / Bluetooth)
- **Updates**: pull from GitHub + Cachix binary cache

## 🗺️ Roadmap

- [x] Phase 1 — Working base (NixOS + Bigscreen + Flatpak)
- [ ] Phase 2 — Graphical OOBE (Wi-Fi, language, timezone, server)
- [ ] Phase 3 — Auto-updates (ARM CI + Cachix + rollback)
- [ ] Phase 4 — Distribution (SD images on Releases + docs)

## 🤝 Contributing

Bug reports, ideas, docs, code, translations — all welcome! See [CONTRIBUTING.md](CONTRIBUTING.md).

## 📄 License

[GNU GPL v3](LICENSE).

## 💬 Community

[Discussions](https://github.com/Copper-Gio/lume-os/discussions) · [Issues](https://github.com/Copper-Gio/lume-os/issues)

---

<div align="center">

*A LUME project — made with ❤️ for home-theater enthusiasts*

</div>
