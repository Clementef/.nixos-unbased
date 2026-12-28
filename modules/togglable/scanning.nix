# requires avahi from networking module
{ config, lib, pkgs, ... }:

let
  cfg = config.my.scanning;
in
{
  options.my.scanning = {
    enable = lib.mkEnableOption "scanning with AirScan and KDE skanpage";
  };

  config = lib.mkIf cfg.enable {
    # SANE scanning with the AirScan (eSCL) backend
    hardware.sane = {
      enable = true;
      extraBackends = [ pkgs.sane-airscan ];
    };

    users.users.main.extraGroups = [ "scanner" "lp" ];

    environment.systemPackages = with pkgs; [
      kdePackages.skanpage   # Plasma 6 scanning app
      sane-airscan
    ];
  };
}


