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
    pkg: (lib.hasPrefix "steam" (lib.getName pkg)) || (lib.hasPrefix "osu" (lib.getName pkg));

  # Games awawa
  programs.steam.enable = true;
  environment.systemPackages = [ pkgs.osu-lazer-bin ];

  # Wireless
  feline.wireless.enable = true;

  # Printer
  services.printing = {
    enable = true;
    drivers = [ pkgs.ipp-usb ];
    cups-pdf.enable = true;
  };
  feline.persist."cups" = {
    path = "/var/lib/cups";
    kind = "config";
  };

  # Turn off shitty builtin analog audio
  services.pipewire.wireplumber.extraConfig."30-disable-devices" = {
    "monitor.alsa.rules" = [
      {
        matches = [ { "device.name" = "alsa_card.pci-0000_0c_00.4"; } ];
        actions.update-props."device.disabled" = true;
      }
    ];
  };
}
