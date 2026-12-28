# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (C) 2026 Copper-Gio

{ config, pkgs, ... }:
{
  hardware.raspberry-pi.fkms-3d.enable = true;
  # fkms-3d parla alla VPU: serve il firmware proprietario Raspberry (assert nixos-hardware)
  hardware.raspberry-pi.firmware.enable = true;
  hardware.graphics.enable = true;
  hardware.enableRedistributableFirmware = true;   # firmware redistribuibile (wifi/bt) — coesiste col sopra

  # Root fs dell'immagine SD (label convenzione nixos; sd-image-aarch64 in Fase 4 la riusa)
  fileSystems."/" = {
    device = "/dev/disk/by-label/NIXOS_SD";
    fsType = "ext4";
  };

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };
  services.pulseaudio.enable = false;

  hardware.bluetooth.enable = true;
  hardware.bluetooth.powerOnBoot = true;

  networking.networkmanager.enable = true;

  environment.systemPackages = [ pkgs.libcec ];
}
