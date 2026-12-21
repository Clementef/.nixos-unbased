{ pkgs, ... }:

{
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
}
