{ pkgs, ... }:
{
  imports = [
    ./backup.nix
    ./hardware.nix
  ];

  # Initrd networking kernel drivers
  boot.kernelModules = [ "igb" ];
  boot.initrd.kernelModules = [ "igb" ];

  # QEMU
  networking.bridges.vmbr0.interfaces = [ "eno1" ];
  networking.firewall.trustedInterfaces = [
    "eno1"
    "vmbr0"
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

  # bupstash
  users.users.piegames = {
    isSystemUser = true;
    group = "piegames";
    home = "/backup/piegames";
    createHome = true;
    shell = pkgs.bashInteractive;
    packages = [ pkgs.bupstash ];
    openssh.authorizedKeys.keys =
      let
        keys = (import ../../../secrets/keys.nix);
      in
      [
        keys.piegames
        ''command="bupstash serve --allow-init --allow-put /backup/piegames/bupstash",restrict ${keys.piegames-backup}''
      ];
  };
  users.groups.piegames = { };
}
