# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (C) 2026 Copper-Gio

{ config, pkgs, ... }:
{
  imports = [
    ./hardware.nix
    ./desktop.nix
    ./apps.nix
  ];
  # Hostname
  networking.hostName = "lume-os";

  # User account
  users.users.tvuser = {
    isNormalUser = true;
    description = "Media Center User";
    extraGroups = [ "wheel" "video" "audio" "input" "networkmanager" ];
    initialPassword = "changeme"; # Temporary: will be replaced by the OOBE
  };

  # Localization (temporary defaults until configured by the OOBE)
  i18n.defaultLocale = "it_IT.UTF-8";
  console.keyMap = "it";
  time.timeZone = "Europe/Rome";

  # Remote access (enabled temporarily for Phase 1 testing)
  services.openssh.enable = true;

  # Nix & binary caches
  nix.settings = {
    experimental-features = [ "nix-command" "flakes" ];
    substituters = [
      "https://cache.nixos.org"
      "https://lume-os.cachix.org"
    ];
    trusted-public-keys = [
      "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
      "lume-os.cachix.org-1:+of8xA2vrRSmyeBpUP+5ZPuW7X8hTtimt4trVHBEnNY="
    ];
  };

  # Storage management & generation limits (SD card)
  nix.gc = {
    automatic = true;
    dates = "weekly";
  };
  nix.optimise.automatic = true;

  # nix-collect-garbage filters by age, not count; prune by count first
  systemd.services.nix-gc.preStart = ''
    ${config.nix.package}/bin/nix-env --profile /nix/var/nix/profiles/system --delete-generations +3
  '';

  boot.loader.generic-extlinux-compatible.configurationLimit = 3;

  system.stateVersion = "26.11";
}
