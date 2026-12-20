{ ... }:
{
  imports = [
    ./backup.nix
    ./disko.nix
    ./hardware.nix

    ./services/homeassistant.nix
  ];

  # Syncthing
  feline.syncthing = {
    enable = true;
    user = "syncthing";
    dataDir = "/media/media/syncthing";
  };

  # Needs DNS
  feline.caddy.routes."mc.catin.eu".redir = "catin.eu";

  # Emergency port, dw about it
  services.openssh.ports = [
    22
    25566
  ];
}
