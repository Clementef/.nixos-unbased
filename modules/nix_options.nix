{ ... }:

{
  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # electron needed for obsidian
  nixpkgs.config.permittedInsecurePackages = [
    "electron-39.8.10"
  ];

  # enable flakes
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
}
