{ ... }:
{
  services.openthread-border-router = {
    enable = true;
    backboneInterfaces = [ "enp3s0f3u1u2c2" ];
    openFirewall = true;

    radio = {
      device = "/dev/serial/by-id/usb-SMLIGHT_SMLIGHT_SLZB-07_f40b527b9373ed1181c968eefdf7b791-if00-port0";
      baudRate = 921600;
      flowControl = true;
    };

    rest.listenAddress = "::";
    web = {
      enable = true;
      listenAddress = "::";
      listenPort = 58082;
    };
  };

  services.matterjs-server = {
    enable = true;
    port = 51322;
    bluetoothSupport = true;
    extraArgs = [ "--bluetooth-adapter=0" ];
  };

  networking.firewall = {
    trustedInterfaces = [ "wpan0" ]; # Make thread work right. Whyyyy.
    allowedTCPPorts = [
      51322 # matter.js
      8081 # otbr rest
      58082 # otbr web
    ];
  };
}
