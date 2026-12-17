{ pkgs }:

pkgs.writeShellApplication {
  name = "panel";

  runtimeInputs = with pkgs; [
    bashmount
    bluetui
    fzf
    networkmanager
    pulsemixer
  ];

  text = builtins.readFile ../panel.sh;
}
