{ pkgs, ... }:
{
  environment.systemPackages = [
    pkgs.trash-cli
  ];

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
