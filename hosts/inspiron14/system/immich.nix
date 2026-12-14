{ ... }:
{
  services.immich = {
    enable = true;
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
