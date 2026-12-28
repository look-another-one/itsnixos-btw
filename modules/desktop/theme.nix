{ pkgs, ... }:
let
  gtkTheme = "adw-gtk3-dark";
  iconTheme = "Papirus-Dark";
  cursorTheme = "Bibata-Modern-Classic";
  cursorSize = 24;

  gtkSettings = ''
    [Settings]
    gtk-theme-name=${gtkTheme}
    gtk-icon-theme-name=${iconTheme}
    gtk-cursor-theme-name=${cursorTheme}
    gtk-cursor-theme-size=${toString cursorSize}
  '';

  # GTK4 reads user CSS only from ~/.config, not from /etc/xdg.
  gtk4Css = pkgs.writeText "gtk.css" ''
    @import url("file://${pkgs.adw-gtk3}/share/themes/${gtkTheme}/gtk-4.0/gtk.css");
  '';
in
{
  environment.systemPackages = with pkgs; [
    adw-gtk3
    papirus-icon-theme
    bibata-cursors
  ];
  environment.pathsToLink = [ "/share/themes" ];

  # Cursor
  xdg.icons.fallbackCursorThemes = [ cursorTheme ];
  environment.sessionVariables = {
    XCURSOR_THEME = cursorTheme;
    XCURSOR_SIZE = toString cursorSize;
    GTK2_RC_FILES = "/etc/gtk-2.0/gtkrc";
  };

  # GTK
  environment.etc."xdg/gtk-3.0/settings.ini".text = gtkSettings;
  environment.etc."xdg/gtk-4.0/settings.ini".text = gtkSettings;
  environment.etc."gtk-2.0/gtkrc".text = ''
    gtk-theme-name="${gtkTheme}"
    gtk-icon-theme-name="${iconTheme}"
    gtk-cursor-theme-name="${cursorTheme}"
    gtk-cursor-theme-size=${toString cursorSize}
  '';
  systemd.tmpfiles.rules = [
    "d /home/humenbeing/.config/gtk-4.0 0755 humenbeing users -"
    "L+ /home/humenbeing/.config/gtk-4.0/gtk.css - - - - ${gtk4Css}"
  ];

  programs.dconf = {
    enable = true;
    profiles.user.databases = [
      {
        settings."org/gnome/desktop/interface" = {
          color-scheme = "prefer-dark";
          gtk-theme = gtkTheme;
          icon-theme = iconTheme;
          cursor-theme = cursorTheme;
          cursor-size = pkgs.lib.gvariant.mkInt32 cursorSize;
        };
      }
    ];
  };

  # Qt
  qt = {
    enable = true;
    style = "adwaita-dark";
  };
  # The NixOS enum has no "gtk3"; the plugin ships with qtbase.
  environment.variables.QT_QPA_PLATFORMTHEME = "gtk3";
}
