# Dell Inspiron 14 5xxx - headless Immich server.
# Disk layout: see ./disko.nix.
{
  config,
  lib,
  pkgs,
  ...
}:

{
  imports = [
    ./hardware-configuration.nix
    ./disko.nix

    ./system/immich.nix
  ];

  boot = {
    loader = {
      efi.canTouchEfiVariables = true;
      systemd-boot.enable = true;
    };

    supportedFilesystems = [ "ext4" ];
  };

  networking = {
    hostName = "inspiron14";

    networkmanager.enable = true;

    firewall.interfaces."tailscale0".allowedTCPPorts = [
      22 # SSH
      2283 # Immich
    ];
  };

  time.timeZone = "Europe/Warsaw";

  i18n.defaultLocale = "en_US.UTF-8";

  users.users."achstu" = {
    isNormalUser = true;

    # Password login is disabled; use the SSH key below instead.
    hashedPassword = "!";

    extraGroups = [
      "wheel"
      "networkmanager"
    ];

    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOeqf0vpaEIp2pRza3wDUF8aU/aAGCZLyCPnwNNtFGHJ achstu@x1c8"
    ];
  };

  # Root has no password and no SSH login (install.sh passes
  # --no-root-passwd); use achstu with the SSH key below.
  services.openssh = {
    enable = true;
    openFirewall = false;
    settings = {
      AllowUsers = [ "achstu" ];
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
      PermitRootLogin = "no";
    };
  };

  services.tailscale = {
    enable = true;
    openFirewall = true; # UDP 41641 - faster direct connections
    authKeyFile = "/var/lib/tailscale/authkey";
  };

  # The account has no password (SSH key only), so allow wheel users to
  # run sudo without a password prompt.
  security.sudo.wheelNeedsPassword = false;

  # This laptop is a server: closing the lid must not suspend it.
  services.logind.settings.Login = {
    HandleLidSwitch = "ignore";
    HandleLidSwitchDocked = "ignore";
    HandleLidSwitchExternalPower = "ignore";
  };

  services.thermald.enable = true;

  services.upower = {
    enable = true;
    criticalPowerAction = "PowerOff";
  };

  zramSwap = {
    enable = true;
    algorithm = "zstd";
  };

  services.fstrim.enable = true;

  nix = {
    settings.experimental-features = [
      "nix-command"
      "flakes"
    ];

    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 14d";
    };
  };

  nixpkgs.config.allowUnfree = true;

  hardware.enableRedistributableFirmware = true;

  environment.systemPackages = with pkgs; [
    curl
    git
    helix
    tree
    nil
  ];

  system.stateVersion = "26.05";
}
