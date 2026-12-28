{ pkgs, ... }:
{
  programs.bash = {
    completion.enable = true;
    shellAliases = {
      ls = "eza --icons=always";
      la = "eza -a --icons=always";
      ll = "eza -a --icons=always";
      lt = "eza -a --tree --level=1 --icons=always";
      c = "clear";
      q = "exit";
      ff = "fastfetch";
      v = "nvim";

      # git
      st = "git status";
      ph = "git push";
      pl = "git pull";
      cm = "git commit -m";
      ad = "git add";

      nix-sw = "nh os switch";
      nix-bt = "nh os boot";

      fastdl = "aria2c -x 16 -s 16 -k 1M -c";
    };
    interactiveShellInit = ''
      bind '"\C-h": backward-kill-word'

      function y() {
        local tmp="$(mktemp -t "yazi-cwd.XXXXX")"
        command yazi "$@" --cwd-file="$tmp"
        if cwd="$(<"$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
          builtin cd -- "$cwd"
        fi
        rm -f -- "$tmp"
      }

      function lg() {
        export LAZYGIT_NEW_DIR_FILE=~/.lazygit/newdir
        command lazygit "$@"
        if [ -f "$LAZYGIT_NEW_DIR_FILE" ]; then
          cd "$(cat "$LAZYGIT_NEW_DIR_FILE")"
          rm -f "$LAZYGIT_NEW_DIR_FILE" > /dev/null
        fi
      }

      if test -n "$KITTY_INSTALLATION_DIR"; then
        export KITTY_SHELL_INTEGRATION="no-rc"
        source "$KITTY_INSTALLATION_DIR/shell-integration/bash/kitty.bash"
      fi

      if [[ "$TERM" != "dumb" && "$TERM" != "linux" ]]; then
        eval "$(${pkgs.starship}/bin/starship init bash --print-full-init)"
      fi
    '';
  };
  environment.systemPackages = [ pkgs.eza ];
}
