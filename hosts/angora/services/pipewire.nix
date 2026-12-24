{ pkgs, ... }: {
  services.pipewire = {
    enable = true;
    systemWide = true;
    socketActivation = false;
    pulse.enable = true;
    audio = {
      enable = true;
    };
  };

  systemd.services.snapclient-local = {
    wantedBy = [
      "pipewire.service"
    ];
    after = [
      "pipewire.service"
    ];
    serviceConfig = {
      ExecStart = "${pkgs.snapcast}/bin/snapclient --player pipewire tcp://localhost:1704";
    };
  };
}
