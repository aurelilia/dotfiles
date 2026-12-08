{
  pkgs,
  lib,
  ...
}:
{
  imports = [
    ./backup.nix
    ./hardware.nix
  ];
  nixpkgs.config.allowUnfreePredicate =
    pkg:
    (lib.hasPrefix "steam" (lib.getName pkg))
    || (lib.hasPrefix "iscan" (lib.getName pkg))
    || (lib.hasPrefix "vmware" (lib.getName pkg));

  # Steam.
  programs.steam.enable = true;

  # Niri configuration
  feline.gui.extraNiri = ''
    output "Dell Inc. DELL S2721D HK7CP43" {
        mode "2560x1440"
        position x=0 y=0
        transform "270"
    }
    output "Samsung Electric Company LU28R55 HNMW602400" {
        mode "3840x2160"
        scale 1.5
        position x=1440 y=780
    }
  '';

  # Wireless
  feline.wireless.enable = true;

  # Printer
  services.avahi.enable = true;
  services.printing = {
    enable = true;
    drivers = [ pkgs.ipp-usb ];
    cups-pdf.enable = true;
  };
  feline.persist."cups" = {
    path = "/var/lib/cups";
    kind = "config";
  };
}
