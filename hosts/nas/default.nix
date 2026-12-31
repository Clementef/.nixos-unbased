{ config, pkgs, ... }:

{
  imports =
    [
      ./hardware-configuration.nix
      ../../modules
    ];

  networking.hostName = "nas";
  system.stateVersion = "26.11";

  my.networking.enable = true;

  # users
  my.nasuser.enable = true;
}
