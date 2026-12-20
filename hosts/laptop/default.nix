{ config, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
      ../../modules
    ];

  networking.hostName = "laptop";
  system.stateVersion = "25.11";

  my.autoRotate.enable = true;
}
