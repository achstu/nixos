{ config, pkgs, ... }:
{
  services.immich = {
    enable = true;
    host = "0.0.0.0"; # nasłuchuje na wszystkich interfejsach...
    port = 2283;
    openFirewall = false; # ...ale firewall otwieramy ręcznie, niżej
    mediaLocation = "/var/lib/immich";

    settings = {
      newVersionCheck.enabled = false;
      map.enabled = false;
    };
  };

  # Port 2283 otwarty tylko na interfejsie Wi-Fi (sprawdź nazwę: ip link)
  networking.firewall.interfaces."wlp0s20f3".allowedTCPPorts = [ 53 2283 ];
  networking.firewall.interfaces."wlp0s20f3".allowedUDPPorts = [ 53 67];
  # Dostęp przez Tailscale (działa też przez publiczne Wi-Fi z izolacją klientów)
  networking.firewall.interfaces."tailscale0".allowedTCPPorts = [ 2283 ];

  # Adres typu http://laptop.local:2283 (mDNS), żeby nie zależeć od zmiennego IP
  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true; # UDP 5353
    # Tylko fizyczne interfejsy - bez docker0, inaczej x1c8.local wskazuje
    # na 172.17.0.1 (most Dockera) i jest nieosiągalny z telefonu.
    allowInterfaces = [ "wlp0s20f3" "enp0s31f6" ];
    publish = {
      enable = true;
      addresses = true;
    };
  };
}
