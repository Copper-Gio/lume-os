# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (C) 2026 Copper-Gio

{ config, pkgs, ... }:
{
  imports = [ ./hardware.nix ./desktop.nix ./apps.nix ];

  networking.hostName = "mansarda";

  users.users.tvuser = {
    isNormalUser = true;
    description = "Utente Media Center";
    extraGroups = [ "wheel" "video" "audio" "input" ];
    initialPassword = "changeme";   # TEMPORANEO: l'OOBE la sostituirà
  };

  # TEMPORANEI: diventeranno scelta al primo avvio (OOBE)
  i18n.defaultLocale = "it_IT.UTF-8";
  console.keyMap = "it";
  time.timeZone = "Europe/Rome";

  services.openssh.enable = true;  # Fase 1: attivo per test

  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  system.stateVersion = "26.11";

  nix.settings.substituters = [
    "https://cache.nixos.org"
    "https://lume-os.cachix.org"
  ];
  nix.settings.trusted-public-keys = [
    "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
    "lume-os.cachix.org-1:+of8xA2vrRSmyeBpUP+5ZPuW7X8hTtimt4trVHBEnNY="
  ];
}
