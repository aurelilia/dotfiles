{ pkgs, ... }: {
  services.pipewire = {
    enable = true;
    systemWide = true;
    socketActivation = false;

    pulse.enable = true;
    audio.enable = true;
    wireplumber = {
      enable = true;
      extraConfig."15-default-bluetooth-settings" = {
        "wireplumber.profiles" = {
          "main" = {
            "monitor.bluez.seat-monitoring" = "disabled";
            "bluez5.roles" = [
              "a2dp_sink"
              "bap_sink"
            ];
            "bluez5"."dummy-avrcp-player" = true;
            "bluez5"."hw-volume" = [
              "hfp_ag"
              "hsp_ag"
              "a2dp_source"
              "a2dp_sink"
            ];
          };
        };
      };
      extraConfig."30-disable-devices" = {
        "monitor.alsa.rules" = [
          {
            matches = [ { "device.name" = "alsa_card.pci-0000_03_00.1"; } ];
            actions.update-props."device.disabled" = true;
          }
          {
            matches = [ { "device.name" = "alsa_card.pci-0000_03_00.6"; } ];
            actions.update-props."device.disabled" = true;
          }
        ];
      };
    };

    extraConfig.pipewire-pulse."20-pulseaudio-tcp-sink"."pulse.cmd" = [
      {
        cmd = "load-module";
        args = "module-native-protocol-tcp listen=0.0.0.0";
      }
      {
        cmd = "load-module";
        args = "module-zeroconf-publish";
      }
    ];
  };
  networking.firewall.allowedTCPPorts = [ 4713 ];

  services.avahi = {
    enable = true;
    openFirewall = true;
    settings.publish = {
      disable-publishing = false;
      disable-user-service-publishing = false;
      publish-addresses = true;
      publish-domain = true;
    };
  };

  security.rtkit.enable = true;
  hardware.bluetooth.enable = true;
  hardware.bluetooth.settings."General" = {
    "JustWorksRepairing" = "always";
    # See: https://www.ampedrftech.com/datasheets/cod_definition.pdf
    # Device Class: Audio/Video, Set-top box, you can use `hciconfig hci0 class` to verify this.
    "Class" = "0x424";
  };

  systemd.services.snapclient-local = {
    wantedBy = [ "pipewire.service" ];
    after = [ "pipewire.service" ];
    serviceConfig = {
      ExecStart = "${pkgs.snapcast}/bin/snapclient --player pipewire tcp://localhost:1704";
    };
  };
}
