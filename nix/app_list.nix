{ pkgs, ... }:
{

  environment.systemPackages = with pkgs; [
    matugen
    unzip
    jq
    rofi
    appimage-run
    # libreoffice
    # texliveMedium
    # distrobox
    # brave-origin
  ];
  programs.dconf.enable = true;
}
