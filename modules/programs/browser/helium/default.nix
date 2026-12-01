{ inputs, ... }:
{
  imports = [
    inputs.helium.nixosModules.default
  ];

  programs.helium = {
    enable = true;
    policies = {
      "PasswordManagerEnabled" = false;
      "BrowserSignin" = 0;
      "SyncDisabled" = true;
      "RestoreOnStartup" = true;
      "ExtensionInstallForcelist" = [
        "hfjbmagddngcpeloejdejnfgbamkjaeg" # vimuim c
        "eimadpbcbfnmbkopoojfekhnkhdbieeh" # darkreader
        "ghmbeldphafepmbegfdlkpapadhbakde" # proton pass
      ];
    };
  };
}
