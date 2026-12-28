{ config, lib, pkgs, ... }:

let
  cfg = config.my.mainuser;
in
{
  options.my.mainuser = {
    enable = lib.mkEnableOption "main user";
  };

  config = lib.mkIf cfg.enable {
    # Define a user account. Don't forget to set a password with ‘passwd’.
    users.users.main = {
      isNormalUser = true;
      uid = 1000;
      home = "/home/main";
      description = "main";
      extraGroups = [ "networkmanager" "wheel" ];
      packages = with pkgs; [
        obsidian
        discord
        bitwarden-desktop # password manager
        anki # flashcards
      ];
    };

    my.users.main.userPackageSets = [
      "encryption"
      "graphical"
      "iphone"
      "media"
      "programming"
      "retroarch"
    ];

    # electron needed for obsidian
    nixpkgs.config.permittedInsecurePackages = [
      "electron-39.8.10"
    ];

    # needed for libimobiledevice iphone connection
    services.usbmuxd.enable = true;
  };
}
