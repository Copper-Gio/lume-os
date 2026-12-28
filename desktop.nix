# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (C) 2026 Copper-Gio

{ config, pkgs, ... }:
{
  services.displayManager.sddm.enable = true;
  services.displayManager.autoLogin = {
    enable = true;
    user = "tvuser";
  };

  services.desktopManager.plasma6.enable = true;
  environment.systemPackages = [ pkgs.kdePackages.plasma-bigscreen ];

  # Nome sessione da verificare sul Pi con:
  #   ls /run/current-system/sw/share/wayland-sessions/
  services.displayManager.sddm.settings.Autologin.Session = "plasma-bigscreen-wayland";
}
