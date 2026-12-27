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

  feline.caddy.routes."${url}" = {
    local-only = true;
    inherit port;
    monitoringEnable = false;
  };
}
