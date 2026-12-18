{ pkgs, ... }:
let
  # nixos-26.11: python3.14-openexr — a test-only dependency of
  # pillow-jxl-plugin (pulled in by immich-ml) — fails to build because its
  # pyproject requires newer `build`/`scikit-build-core` than nixpkgs ships.
  # Disabling the pillow-jxl-plugin test suite drops that unused dependency.
  immich-ml = pkgs.immich-ml.override {
    python3 = pkgs.python3.override {
      packageOverrides = _pfinal: pprev: {
        pillow-jxl-plugin = pprev.pillow-jxl-plugin.overridePythonAttrs (_: {
          doCheck = false;
        });
      };
    };
  };
in
{
  services.immich = {
    enable = true;
    package = pkgs.immich.override { inherit immich-ml; };
    host = "0.0.0.0";
    port = 2283;
    openFirewall = false; # firewall is opened only on tailscale0 in default.nix
    mediaLocation = "/var/lib/immich";

    settings = {
      newVersionCheck.enabled = false;
      map.enabled = false;
    };
  };
}
