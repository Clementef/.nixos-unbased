{ config, lib, pkgs, ... }:

let
  cfg = config.my.networking;
in
{
  options.my.networking = {
    enable = lib.mkEnableOption "network manager and other network-related software";

    avahi.enable = lib.mkEnableOption "avahi network discovery";
    mullvad = {
      enable = lib.mkEnableOption "mullvad VPN";
      gui.enable = lib.mkEnableOption "mullvad GUI";
    };
  };

  config = lib.mkIf cfg.enable ( lib.mkMerge [
    {
      # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

      # Configure network proxy if necessary
      # networking.proxy.default = "http://user:password@proxy:port/";
      # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

      # Enable networking
      networking.networkmanager.enable = true;
    }

    (lib.mkIf cfg.avahi.enable {
      services.avahi = {
        enable = true;
        nssmdns4 = true;
        openFirewall = true;
      };
    })

    (lib.mkIf cfg.mullvad.enable {
      services.mullvad-vpn = {
        enable = true;
        gui.enable = cfg.mullvad.gui.enable;
      };
    })
  ]);
}
