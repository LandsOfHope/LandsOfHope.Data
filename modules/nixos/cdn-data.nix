{
  lib,
  config,
  pkgs,
  inputs,
  ...
}:
let
  cfg = config.services.landsofhope.cdn-data;
  https = cfg.useACMEHost != null;
in
{
  config = {
    services.caddy.virtualHosts.${
      if https then "https://${cfg.useACMEHost}" else "http://${cfg.hostname}"
    } =
    {
      extraConfig = ''
        ${lib.concatMapStrings (origin: "import cors ${origin}\n") cfg.corsOrigins}
        file_server {
          root ${cfg.package}
        }
      '';
    }
    // lib.optionalAttrs https {
      inherit (cfg) useACMEHost;
    };
    synackdoche.reverseProxy.cors = {
      allowedOrigins = lib.mkDefault cfg.corsOrigins;
      enable = lib.mkDefault (cfg.corsOrigins != [ ]);
    };
  };
  imports = [
    inputs.synackdoche-caddy.nixosModules.configuration
    inputs.synackdoche-caddy.nixosModules.caddy
  ];
  meta.description = "Serves the generated landsofhope-cdn-data tree from Caddy under a host name.";
  options.services.landsofhope.cdn-data = {
    corsOrigins = lib.mkOption {
      default = [ ];
      description = "Origins to import the `cors` snippet for.";
      type = lib.types.listOf lib.types.str;
    };
    hostname = lib.mkOption {
      default = "lohdata.dev";
      description = "The host name Caddy serves the generated data under.";
      type = lib.types.str;
    };
    package = lib.mkOption {
      default = inputs.self.packages.${pkgs.hostPlatform.system}.landsofhope-cdn-data;
      description = "The generated data tree to serve, e.g. this flake's `landsofhope-cdn-data` package.";
      type = lib.types.package;
    };
    useACMEHost = lib.mkOption {
      default = cfg.hostname;
      description = "ACME certificate to serve under; null means plain HTTP.";
      type = lib.types.nullOr lib.types.str;
    };
  };
}
