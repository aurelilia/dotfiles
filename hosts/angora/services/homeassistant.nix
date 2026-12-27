{
  pkgs-unstable,
  ...
}:
let
  url = "home.catin.eu";
  port = 51321;
in
{
  catppuccin.home-assistant.enable = false; # ???
  services.home-assistant = {
    enable = true;
    configDir = "/persist/data/hassio";
    package = pkgs-unstable.home-assistant;
    config = null;

    # https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/home-assistant/component-packages.nix
    extraComponents = [
      "default_config"
      "esphome"
      "met"
      "zha"
      "mqtt"
      "local_todo"
      "ping"
      "caldav"
      "matter"
      "otbr"
      "thread"
      "wled"
      "luci"
      "music_assistant"
      "snapcast"
    ];

    extraPackages =
      python3Packages: with python3Packages; [
        aiocache # MASS
        babel # homekeeper
      ];
  };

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

  services.avahi = {
    enable = true;
    openFirewall = true;
    settings.publish = {
      "disable-publishing" = false;
      publish-addresses = true;
      publish-domain = true;
    };
  };
  services.music-assistant = {
    enable = true;
    openFirewall = true;
    providers = [
      "builtin"
      "sendspin"
      "hass"
      "snapcast"
      "opensubsonic"
      "subsonic_scrobble"
      "ytmusic"
      "genius_lyrics"
      "lrclib"
      "tidal"
    ];
  };
  networking.firewall.allowedTCPPorts = [
    8095 # MA
    # Snapcast
    1704
    1705
    1780
  ];

  feline.caddy.routes."${url}" = {
    local-only = true;
    inherit port;
    monitoringEnable = false;
  };
  feline.caddy.routes."thread.catin.eu" = {
    local-only = true;
    port = 8081;
    monitoringEnable = false;
  };
  feline.caddy.routes."home-music.catin.eu" = {
    local-only = true;
    port = 8095;
    monitoringEnable = false;
  };
}
