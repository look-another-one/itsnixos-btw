{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    appimage-run
    fastfetch
    kitty
    btop
    zed-editor
  ];

  environment.etc = {
    "xdg/fastfetch/config.jsonc".source = ../config/fastfetch/config.jsonc;
    "xdg/kitty/kitty.conf".source = ../config/kitty/kitty.conf;
    "xdg/btop/btop.conf".source = ../config/btop/btop.conf;
    # environment.etc."xdg/zed/settings.json".source = ../../config/zed/settings.json;
  };

}
