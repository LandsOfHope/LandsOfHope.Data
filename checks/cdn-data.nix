{
  inputs,
  system,
  ...
}:
let
  package = inputs.self.packages.${system}.landsofhope-cdn-data;
  pkgs = inputs.nixpkgs.legacyPackages.${system};
in
pkgs.testers.runNixOSTest {
  name = "cdn-data";
  node.specialArgs = { inherit inputs; };
  nodes.machine = { config, ... }: {
    imports = [ inputs.self.nixosModules.cdn-data ];
    networking = {
      domain = "test";
      firewall.allowedTCPPorts = [ 80 ];
      hostName = "lohdata";
      hosts."127.0.0.1" = [ config.networking.fqdn ];
    };
    services.landsofhope.cdn-data = {
      hostname = config.networking.fqdn;
      useACMEHost = null;
    };
    synackdoche.reverseProxy = {
      publicDomain = config.networking.domain;
      revocation.enable = false;
    };
    system.stateVersion = "26.05";
    users.groups.acme = { };
  };
  testScript =
    { nodes, ... }:
    ''
      machine.wait_for_unit("caddy.service")
      machine.wait_for_open_port(80)
      machine.succeed(
          "curl -fsS http://${nodes.machine.networking.fqdn}/player-images.json"
          " | cmp - ${package}/player-images.json"
      )
      for path in ["LICENSE", "flake.nix"]:
          machine.succeed("test ! -e ${package}/" + path)
          status = machine.succeed(
              "curl -s -o /dev/null -w '%{http_code}' "
              + "http://${nodes.machine.networking.fqdn}/" + path
          ).strip()
          assert status == "404", path + " from dist-exclude was served with " + status
    '';
}
// {
  meta.description = "Boots the cdn-data module and asserts Caddy serves the generated tree byte for byte.";
}
