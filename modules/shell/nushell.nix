{ ... }:
{


  programs.nushell = {
    enable = true;
    interactiveShellInit = ''
      $env.config.show_banner = false
      $env.config.buffer_editor = "nvim"
      $env.config.edit_mode = "vi"

      $env.config.keybindings = (
        $env.config.keybindings | append {
          name: ctrl-backspace
          modifier: control
          keycode: char_h
          mode: [emacs vi_insert]
          event: { edit: BackspaceWord }
        }
      )

      # General aliases
      alias c = clear
      alias q = exit
      alias ff = fastfetch
      alias v = nvim
      alias nix-sw = nh os switch
      alias nix-bt = nh os boot
      alias fastdl = aria2c -x 16 -s 16 -k 1M -c

      # Git aliases
      alias st = git status
      alias ph = git push
      alias pl = git pull
      alias cm = git commit -m
      alias ad = git add
    '';
  };
}
