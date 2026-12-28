{ ... }:
{
  programs.nh = {
    enable = true;
    flake = "/home/humenbeing/itsnixos-btw";
  };

  programs.nh.clean = {
    enable = true;
  };

  programs.nix-ld.enable = true;

  nix.settings = {
    auto-optimise-store = true;
    experimental-features = [
      "nix-command"
      "flakes"
    ];
    extra-substituters = [ "https://noctalia.cachix.org" ];
    extra-trusted-public-keys = [
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
    ];
  };

  nixpkgs.config.allowUnfree = true;
}
