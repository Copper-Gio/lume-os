# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (C) 2026 Copper-Gio

{ config, pkgs, ... }:
{
  # Full KMS (vc4-kms-v3d) is enabled via nixos-hardware's generated config.txt
  hardware.raspberry-pi.firmware.enable = true;
  hardware.graphics.enable = true;
  hardware.enableRedistributableFirmware = true; # Wi-Fi / Bluetooth firmware

  # Root filesystem (kept until raspberrypi-sd is split in flake.nix)
  fileSystems."/" = {
    device = "/dev/disk/by-label/NIXOS_SD";
    fsType = "ext4";
  };

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    pulse.enable = true;
  };
  services.pulseaudio.enable = false;

  hardware.bluetooth.enable = true;
  hardware.bluetooth.powerOnBoot = true;

  networking.networkmanager.enable = true;

  # Local network discovery (lume-os.local and .local hostnames)
  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
    settings.publish = {
      disable-publishing = false;
      disable-user-service-publishing = false;
      publish-addresses = true;
    };
  };

  # CLI debugging tools (plasma-bigscreen already links libcec natively)
  environment.systemPackages = [ pkgs.libcec ];
}
