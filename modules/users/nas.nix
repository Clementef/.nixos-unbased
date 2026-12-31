{ config, lib, pkgs, ... }:

let
  cfg = config.my.nasuser;
in
{
  options.my.nasuser = {
    enable = lib.mkEnableOption "nas user";
  };

  config = lib.mkIf cfg.enable {
    users.users.nas = {
      isNormalUser = true;
      uid = 1003;
      description = "nas";
      extraGroups = [ "networkmanager" "wheel" ];
      packages = with pkgs; [];
    };


    my.users.nas.userPackageSets = [
      "encryption"
      "programming"
    ];
  };
}
