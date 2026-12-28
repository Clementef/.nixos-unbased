{ config, pkgs, ... }:

{
  imports =
    [
      ./hardware-configuration.nix
      ../../modules
    ];

  networking.hostName = "laptop";
  system.stateVersion = "25.11";

  my.audio.enable = true;
  my.networking.enable = true;
  my.bluetooth.enable = true;
  my.printing.enable = true;
  my.scanning.enable = true;
  my.desktop.enable = true;
  my.externalStorage.enable = true;
  my.autoRotate.enable = true;

  # users
  my.mainuser.enable = true;
  my.testuser.enable = true;
}
