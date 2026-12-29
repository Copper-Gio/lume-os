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

  # Registra la sessione Bigscreen e la usa per l'autologin
  services.displayManager.sessionPackages = [ pkgs.kdePackages.plasma-bigscreen ];
  services.displayManager.defaultSession = "plasma-bigscreen-wayland";
}
