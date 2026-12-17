{
  pkgs,
  ...
}:

let
  panel = import ../scripts/panel.nix { inherit pkgs; };
in
{
  home.packages = [
    pkgs.brightnessctl
    pkgs.pulseaudio # pactl
    pkgs.grim
    pkgs.slurp
    pkgs.swappy
  ];

  programs.i3status = {
    enable = true;
    enableDefault = false;

    general = {
      colors = true;
      interval = 30;
    };

    modules = {
      "battery all" = {
        position = 1;
        settings.format = "%status %percentage %remaining";
      };

      "wireless _first_" = {
        position = 2;
        settings = {
          format_up = "W: (%quality) %essid";
          format_down = "W: down";
        };
      };

      "disk /" = {
        position = 3;
        settings.format = "DSK %avail";
      };

      memory = {
        position = 4;
        settings.format = "MEM %used / %total";
      };

      load = {
        position = 5;
        settings.format = "load %1min";
      };

      "tztime local" = {
        position = 6;
        settings.format = "%Y-%m-%d %H:%M";
      };
    };
  };

  wayland.windowManager.sway = {
    enable = true;
    wrapperFeatures.gtk = true; # Fixes common issues with GTK 3 apps

    extraConfig = ''
      default_border none
      default_floating_border none

      for_window [app_id="panel"] floating enable, move position center
    '';

    config = rec { # rec??
      modifier = "Mod4";

      terminal = "kitty";

      startup = [
        # Launch Firefox on start
        { command = "firefox"; }
      ];


      input."type:keyboard" = {
        xkb_layout = "pl";
      };

      input."type:touchpad" = {
        tap = "enabled";
        tap_button_map = "lrm";
        natural_scroll = "enabled";
      };

      input."2:10:TPPS/2_Elan_TrackPoint" = {
        natural_scroll = "enabled";
      };

      bars = [
        {
          id = "bar-0";
          mode = "dock";
          hiddenState = "hide";
          position = "bottom";
          statusCommand = "${pkgs.i3status}/bin/i3status";
          workspaceButtons = true;
          workspaceNumbers = true;
          trayOutput = "primary";
          fonts = {
            names = [ "FiraCode Nerd Font" ];
            size = 14.0;
          };
        }
      ];

      keybindings = {
        # window management
        "Mod4+w" = "kill";

        # brightness
        "XF86MonBrightnessDown" = "exec ${pkgs.brightnessctl}/bin/brightnessctl set 5%-";
        "XF86MonBrightnessUp" = "exec ${pkgs.brightnessctl}/bin/brightnessctl set 5%+";

        # screenshots
        # TODO remove swappy xd
        "Print" = "exec mkdir -p ~/screenshots && ${pkgs.grim}/bin/grim ~/screenshots/$(date +%Y%m%d_%H%M%S).png";
        "Mod4+Print" = "exec ${pkgs.grim}/bin/grim -g \"$(${pkgs.slurp}/bin/slurp)\" - | ${pkgs.swappy}/bin/swappy -f -";

        # volume
        "XF86AudioLowerVolume" = "exec ${pkgs.pulseaudio}/bin/pactl set-sink-volume @DEFAULT_SINK@ -5%";
        "XF86AudioRaiseVolume" = "exec ${pkgs.pulseaudio}/bin/pactl set-sink-volume @DEFAULT_SINK@ +5%";
        "XF86AudioMute" = "exec ${pkgs.pulseaudio}/bin/pactl set-sink-mute @DEFAULT_SINK@ toggle";

        # launch apps
        "Mod4+e" = "exec ${pkgs.firefox}/bin/firefox";
        "Mod4+Return" = "exec ${pkgs.kitty}/bin/kitty";
        "Mod4+p" = "exec ${pkgs.foot}/bin/foot --app-id=panel --title=panel ${panel}/bin/panel";

        # workspaces 1-10
        "Mod4+1" = "workspace number 1";
        "Mod4+2" = "workspace number 2";
        "Mod4+3" = "workspace number 3";
        "Mod4+4" = "workspace number 4";
        "Mod4+5" = "workspace number 5";
        "Mod4+6" = "workspace number 6";
        "Mod4+7" = "workspace number 7";
        "Mod4+8" = "workspace number 8";
        "Mod4+9" = "workspace number 9";
        "Mod4+0" = "workspace number 10";

        # move focused window to a workspace
        "Mod4+Shift+1" = "move container to workspace number 1";
        "Mod4+Shift+2" = "move container to workspace number 2";
        "Mod4+Shift+3" = "move container to workspace number 3";
        "Mod4+Shift+4" = "move container to workspace number 4";
        "Mod4+Shift+5" = "move container to workspace number 5";
        "Mod4+Shift+6" = "move container to workspace number 6";
        "Mod4+Shift+7" = "move container to workspace number 7";
        "Mod4+Shift+8" = "move container to workspace number 8";
        "Mod4+Shift+9" = "move container to workspace number 9";
        "Mod4+Shift+0" = "move container to workspace number 10";
      };
    };
  };
}
