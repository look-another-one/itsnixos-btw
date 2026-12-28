{
  inputs,
  lib,
  pkgs,
  ...
}:
{
  imports = [ inputs.mangowm.nixosModules.mango ];

  programs.mango.enable = true;

  environment.systemPackages = with pkgs; [
    xdg-desktop-portal-wlr
    xdg-desktop-portal
    swaylock-effects
    playerctl
  ];

  systemd.tmpfiles.rules = [
    "L+ /home/humenbeing/.config/mango - - - - /home/humenbeing/itsnixos-btw/config/mango"
  ];

  programs.dconf.enable = true;
  services.gnome.gnome-keyring.enable = true;
  security.pam.services.swaylock = { };
  security.pam.services.greetd.enableGnomeKeyring = true;

  xdg.portal = {
    enable = true;
    wlr = {
      enable = true;
      settings = {
        screencast = {
          chooser_type = "simple";
          chooser_cmd = "LD_LIBRARY_PATH=${
            pkgs.lib.makeLibraryPath [ pkgs.fontconfig.lib ]
          } ${pkgs.wlr-utils}/bin/wlr-chooser";
        };
      };
    };
    extraPortals = [
      inputs.luciole.packages.${pkgs.stdenv.hostPlatform.system}.default
      pkgs.xdg-desktop-portal-gtk
    ];
    config.mango = lib.mkForce {
      default = [ "gtk" ];
      "org.freedesktop.impl.portal.FileChooser" = [
        "luciole"
        "gtk"
      ];
      "org.freedesktop.impl.portal.ScreenCast" = [ "wlr" ];
      "org.freedesktop.impl.portal.Screenshot" = [ "wlr" ];
      "org.freedesktop.impl.portal.Secret" = [ "gnome-keyring" ];
      "org.freedesktop.impl.portal.Inhibit" = [ "none" ];
    };
  };
}
