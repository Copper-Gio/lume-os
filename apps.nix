# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (C) 2026 Copper-Gio

{ lib, pkgs, ... }:
let
  defaultApps = [
    "io.github.kolunmi.Bazaar"
    "com.github.tchx84.Flatseal"
    "io.github.flattool.Warehouse"
    "io.moonfin.moonfin"
  ];
  defaultAppsFile = pkgs.writeText "lume-default-flatpaks" (
    lib.concatStringsSep "\n" defaultApps + "\n"
  );
  markerFile = "/var/lib/lume-flatpak-apps";
in
{
  services.flatpak.enable = true;
  xdg.portal.enable = true;

  systemd.services.flatpak-firstboot-setup = {
    description = "Configure Flathub and install default Flatpak apps";
    after = [ "network-online.target" ];
    wants = [ "network-online.target" ];
    path = [ pkgs.flatpak pkgs.diffutils pkgs.coreutils ];
    serviceConfig = {
      Type = "oneshot";
      TimeoutStartSec = "15min";
    };
    script = ''
      if [ -f "${markerFile}" ] && cmp -s "${defaultAppsFile}" "${markerFile}"; then
        exit 0
      fi

      flatpak remote-add --system --if-not-exists flathub \
        https://dl.flathub.org/repo/flathub.flatpakrepo

      failed=0
      for app in ${lib.escapeShellArgs defaultApps}; do
        if flatpak info --system "$app" >/dev/null 2>&1; then
          echo "Already installed: $app"
        elif ! flatpak install --system -y --noninteractive flathub "$app"; then
          echo "ERROR: failed to install $app" >&2
          failed=1
        fi
      done

      if [ "$failed" -ne 0 ]; then
        echo "One or more Flatpak installs failed; will retry on next run." >&2
        exit 1
      fi

      cat "${defaultAppsFile}" > "${markerFile}.tmp"
      mv "${markerFile}.tmp" "${markerFile}"
    '';
  };

  # Decouple downloads from boot and retry automatically until complete
  systemd.timers.flatpak-firstboot-setup = {
    description = "Retry default Flatpak setup until complete";
    wantedBy = [ "timers.target" ];
    timerConfig = {
      OnBootSec = "1min";
      OnUnitInactiveSec = "10min";
    };
  };

  # Weekly Flatpak updates and removal of unused runtimes (16 GB SD card)
    systemd.services.flatpak-update = {
      description = "Update system Flatpak apps and prune unused runtimes";
      after = [ "network-online.target" "flatpak-firstboot-setup.service" ];
      wants = [ "network-online.target" ];
      path = [ pkgs.flatpak ];
      serviceConfig = {
        Type = "oneshot";
        TimeoutStartSec = "30min";
      };
      script = ''
        flatpak update --system -y --noninteractive
        flatpak uninstall --system --unused -y --noninteractive
      '';
    };

    systemd.timers.flatpak-update = {
      description = "Weekly system Flatpak update";
      wantedBy = [ "timers.target" ];
      timerConfig = {
        OnCalendar = "weekly";
        Persistent = true;
        RandomizedDelaySec = "1h";
      };
    };
}
