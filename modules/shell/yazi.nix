{ pkgs, ... }:
let
  # `y`: open yazi and cd to the last directory on exit (Nushell).
  yaziNu = pkgs.writeTextDir "share/nushell/vendor/autoload/yazi.nu" ''
    def --env y [...args] {
      let tmp = (mktemp -t "yazi-cwd.XXXXXX")
      ^yazi ...$args --cwd-file $tmp
      let cwd = (open $tmp)
      if $cwd != $env.PWD and ($cwd | path exists) {
        cd $cwd
      }
      rm -fp $tmp
    }
  '';
in
{
  environment.systemPackages = [
    pkgs.trash-cli
    yaziNu
  ];
  environment.pathsToLink = [ "/share/nushell" ];

  programs.yazi = {
    enable = true;
    plugins = {
      git = pkgs.yaziPlugins.git;
      omni-trash = pkgs.yaziPlugins.omni-trash;
    };
    initLua = pkgs.writeText "init.lua" ''
      require("git"):setup()
    '';
    settings.yazi = {
      mgr.show_symlink = true;
      plugin.prepend_fetchers = [
        {
          url = "*";
          run = "git";
          group = "git";
        }
        {
          url = "*/";
          run = "git";
          group = "git";
        }
      ];
    };
    settings.keymap.mgr.prepend_keymap = [
      {
        on = "R";
        run = "plugin omni-trash";
        desc = "Open Omni Trash";
      }
    ];
  };
}
