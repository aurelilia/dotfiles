{ ... }: {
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
  systemd.services.music-assistant.environment = {
    MASS_APP_VARS_FILE = "/var/lib/music-assistant/secrets.json";
  };

  networking.firewall.allowedTCPPorts = [
    8095 # MA
    # Snapcast
    1704
    1705
    1780
  ];

  feline.caddy.routes."home-music.catin.eu" = {
    local-only = true;
    port = 8095;
    monitoringEnable = false;
  };
}
