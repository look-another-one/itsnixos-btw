{ pkgs, ... }:
let
  # Nushell has no NixOS module. It loads *.nu files from
  # <XDG_DATA_DIRS>/nushell/vendor/autoload after config.nu.
  nuConfig = pkgs.writeTextDir "share/nushell/vendor/autoload/config.nu" ''
    $env.config.show_banner = false
    alias c = clear
    alias q = exit
    alias ff = fastfetch
    alias v = nvim

    # git alias
    alias st = git status
    alias ph = git push
    alias pl = git pull
    alias cm = git commit -m
    alias ad = git add
    alias nix-sw = nh os switch
    alias nix-bt = nh os boot
    alias fastdl = aria2c -x 16 -s 16 -k 1M -c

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

      def --env lg [...args] {
        $env.LAZYGIT_NEW_DIR_FILE = "~/.lazygit/newdir" | path expand
        lazygit ...$args
        if ($env.LAZYGIT_NEW_DIR_FILE | path exists) {
          cd (open $env.LAZYGIT_NEW_DIR_FILE)
          rm -f $env.LAZYGIT_NEW_DIR_FILE
        }
      }
  '';

  # Generated once at build time instead of on every shell start.
  starshipNu = pkgs.runCommand "starship-nushell" { } ''
    mkdir -p $out/share/nushell/vendor/autoload
    HOME=$TMPDIR ${pkgs.starship}/bin/starship init nu \
      > $out/share/nushell/vendor/autoload/starship.nu
  '';
in
{
  environment.systemPackages = [
    pkgs.nushell
    nuConfig
    pkgs.starship
    starshipNu
  ];
  environment.pathsToLink = [ "/share/nushell" ];
}
