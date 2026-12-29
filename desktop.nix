# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (C) 2026 Copper-Gio

{ pkgs, ... }:
{
  services.displayManager.sddm.enable = true;
  services.displayManager.autoLogin = {
    enable = true;
    user = "tvuser";
  };

  services.desktopManager.plasma6 = {
    enable = true;
    # Pure Qt 6 system (drop unused Qt 5 / KF5 integration packages)
    enableQt5Integration = false;
  };

  # Drop desktop apps redundant on a TV media center (Bazaar/Warehouse replace Discover)
  environment.plasma6.excludePackages = with pkgs.kdePackages; [
    discover
    qrca
    plasma-browser-integration
    plasma-workspace-wallpapers
    ark
    elisa
    gwenview
    okular
    kate
    ktexteditor
    khelpcenter
    dolphin
    baloo-widgets
    dolphin-plugins
    spectacle
    ffmpegthumbs
    krdp
  ];

  environment.systemPackages = [ pkgs.kdePackages.plasma-bigscreen ];

  # Register the Bigscreen session and use it for autologin
  services.displayManager.sessionPackages = [ pkgs.kdePackages.plasma-bigscreen ];
  services.displayManager.defaultSession = "plasma-bigscreen-wayland";
}
