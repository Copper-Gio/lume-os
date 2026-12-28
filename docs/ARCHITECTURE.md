# Architecture

LUME is an appliance-style media-center OS for the Raspberry Pi 4.
This document explains how it is built, updated and rolled back.

## High-level design

Two clearly separated layers:

| Layer | Managed by | Lives in | Update model |
|---|---|---|---|
| Base OS (NixOS + Plasma Bigscreen) | Nix (declarative) | /nix/store | Atomic, pull-based, rollbackable |
| User apps (Moonfin, Bazaar, …) | Flatpak (imperative) | /var/lib/flatpak | Independent, user-driven |

The base OS is a pure function of this repository: same commit, same system.
User apps live outside /nix/store, so they survive OS rebuilds and never
pollute the declarative config.

## Repository layout

- flake.nix, configuration.nix, hardware.nix, desktop.nix, apps.nix
  — the whole NixOS system (kept at repo root so nix build works).
- assets/ — brand assets (logo, variants, OS icon).
- docs/ — this documentation.
- .github/ — CI workflows and issue/PR templates.

## Build & update pipeline

    git push ──► GitHub Actions (ubuntu-24.04-arm, native aarch64)
                     │  nix build .#nixosConfigurations.raspberrypi…
                     ▼
                 Cachix binary cache  ──►  device pulls prebuilt closures
                     │
                     ▼  (release workflow, Phase 4)
                 sdImage ──► GitHub Releases ──► end-user flash

- CI builds natively on ARM64 runners (no emulation), then pushes results
  to a Cachix cache so devices (and future CI runs) download instead of compile.
- Rollback comes free from Nix: every successful switch is a generation;
  a bad update can be reverted by booting the previous generation.
- First-boot setup (apps.nix) is a oneshot systemd service guarded by a
  marker file (/var/lib/lume-setup-done): it adds Flathub and installs the
  base app set exactly once.

## Customization (fork model)

LUME is meant to be forked: change the Nix modules, build your own image,
deploy it. Personal customizations do not need to be upstreamed.

## Licensing

GPL-3.0-or-later. Every source file carries an SPDX identifier and a
copyright notice.
