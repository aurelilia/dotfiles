{ lib, ... }:
{
  imports = [
    ./backup.nix
    ./disko.nix
    ./hardware.nix

    ./services/homeassistant.nix
    ./services/matter.nix
    ./services/musicassistant.nix
    ./services/pipewire.nix
  ];

  # Syncthing
  feline.syncthing = {
    enable = true;
    user = "syncthing";
    dataDir = "/media/media/syncthing";
  };

  # Needs DNS
  feline.caddy.routes."mc.catin.eu".redir = "catin.eu";

  # Logind is sometimes weird, this is a server!!
  services.logind.settings.Login = {
    HandlePowerKey = lib.mkForce "ignore";
    HandleLidSwitch = lib.mkForce "ignore";
    HandleLidSwitchExternalPower = lib.mkForce "ignore";
  };

  # Emergency port, dw about it
  services.openssh.ports = [
    22
    25566
  ];
}
