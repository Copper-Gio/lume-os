# Contributing to LUME

Thanks for your interest! LUME is GPL-3.0-or-later; by contributing you agree your
contributions are licensed under the same terms.

## Ways to contribute
- 🐛 Bug reports & 💡 ideas → [Issues](https://github.com/Copper-Gio/lume-os/issues)
- 📝 Docs, 💻 code, 🌍 translations → Pull Requests

## Setup
```bash
git clone https://github.com/Copper-Gio/lume-os.git
cd lume-os
nix build .#nixosConfigurations.raspberrypi.config.system.build.toplevel
