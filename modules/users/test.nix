{ config, lib, pkgs, ... }:

let
  cfg = config.my.testuser;
in
{
  options.my.testuser = {
    enable = lib.mkEnableOption "test user";
  };

  config = lib.mkIf cfg.enable {
    users.users.test = {
      isNormalUser = true;
      uid = 1003;
      description = "test";
      extraGroups = [ "networkmanager" "wheel" ];
      packages = with pkgs; [];
    };


    my.users.test.userPackageSets = [
      "graphical"
      "media"
      "encryption"
    ];
  };
}
