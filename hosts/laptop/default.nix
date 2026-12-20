{ config, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
      ../../modules
    ];

  networking.hostName = "laptop";
  system.stateVersion = "25.11";

  my.audio.enable = true;
  my.bluetooth.enable = true;
  my.printing.enable = true;
  my.desktop.enable = true;
  my.externalStorage.enable = true;
  my.autoRotate.enable = true;
}
