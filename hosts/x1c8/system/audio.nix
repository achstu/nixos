{ pkgs, ... }:

{
  # Enable sound with pipewire.
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;

    # libpipewire-module-x11-bell segfaults on X11 I/O errors, which kills
    # PipeWire and leaves Firefox without a working mic until it is restarted.
    extraConfig.pipewire."10-disable-x11-bell" = {
      context.properties."module.x11.bell" = false;
    };
  };

  environment.systemPackages = with pkgs; [
    x264
    x265
  ];
}