{ config, pkgs, ... }:
{
  services.audiobookshelf = {
    enable = true;
    host = "0.0.0.0"; # nasłuchuje na wszystkich interfejsach...
    port = 13378; # domyślny port Audiobookshelf
    openFirewall = false; # ...ale firewall otwieramy ręcznie, niżej
    dataDir = "audiobookshelf"; # konfiguracja i metadane w /var/lib/audiobookshelf
  };

  # Biblioteka audiobooków — katalog zapisywalny przez użytkownika usługi.
  # Pliki można tam wrzucać np. przez `sudo -u audiobookshelf ...` lub grupę.
systemd.tmpfiles.rules = [
  "d /var/lib/audiobookshelf/media 0750 audiobookshelf audiobookshelf -"
  "d /var/lib/audiobookshelf/media/audiobooks 0750 audiobookshelf audiobookshelf -"
  "d /var/lib/audiobookshelf/media/podcasts 0750 audiobookshelf audiobookshelf -"
];
  # Port otwarty tylko na interfejsie Wi-Fi (sprawdź nazwę: ip link)
  networking.firewall.interfaces."wlp0s20f3".allowedTCPPorts = [ 13378 ];
  # Dostęp przez Tailscale (działa też przez publiczne Wi-Fi z izolacją klientów)
  networking.firewall.interfaces."tailscale0".allowedTCPPorts = [ 13378 ];
}
