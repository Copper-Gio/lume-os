# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (C) 2026 Copper-Gio

{ config, pkgs, ... }:
{
  services.flatpak.enable = true;
  xdg.portal.enable = true;

  systemd.services.flatpak-firstboot-setup = {
    description = "Aggiunge Flathub e installa le app base (prima esecuzione)";
    wantedBy = [ "multi-user.target" ];
    after  = [ "network-online.target" ];
    wants  = [ "network-online.target" ];
    unitConfig.ConditionPathExists = "!/var/lib/lume-setup-done";
    path = [ pkgs.flatpak ];
    serviceConfig.Type = "oneshot";
    script = ''
      flatpak remote-add --if-not-exists flathub \
        https://dl.flathub.org/repo/flathub.flatpakrepo
      flatpak install -y --noninteractive flathub io.moonfin.moonfin           || echo "WARN: Moonfin"
      flatpak install -y --noninteractive flathub com.github.tchx84.Flatseal   || echo "WARN: Flatseal"
      flatpak install -y --noninteractive flathub io.github.flattool.Warehouse || echo "WARN: Warehouse"
      flatpak install -y --noninteractive flathub io.github.bazaar.Bazaar      || echo "WARN: Bazaar (verifica ID)"
      touch /var/lib/lume-setup-done
    '';
  };
}
