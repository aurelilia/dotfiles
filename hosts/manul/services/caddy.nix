{ ... }:
let
  root = "/persist/data/caddy/srv";
in
{
  # Static public pages are defined here.
  feline.caddy.routes = {
    # the kitty
    "catin.eu".root = "${root}/html";
    "elia.garden".redir = "catin.eu";
    "branding.catin.eu".root = ../../../branding;
    "gamelin.catin.eu".root = "${root}/gamelin";
    "gamegirl.catin.eu".root = "${root}/gamegirl";

    # familia
    "elentari.eu".root = "${root}/elentari";
    "tessa.dog" = {
      root = "${root}/tessa";
      no-robots = false;
    };

    # Silex
    "staging.silex-da.de" = {
      root = "${root}/silex";
      # private.
      extra = ''
        basic_auth {
          silex $2a$14$/6.YJzZyC/7Uws75mKQeNePtl1CUBoftQ1ekuhc93gwJ.K8KEAERW
        }
      '';
    };

    # Google telemetry workaround for some networks
    "http://connectivitycheck.gstatic.com" = {
      extra = "respond /generate_204 204";
      configureDns = false;
      monitoringEnable = false;
    };
  };
}
