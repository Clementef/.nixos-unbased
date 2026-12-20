{ config, lib, pkgs, ... }:

let
  cfg = config.my.externalStorage;
  # from `lsusb`: ID vendor:product
  bridge = { vendor = "174c"; product = "55aa"; };
in
{
  options.my.externalStorage = {
    enable = lib.mkEnableOption "external BTRFS storage";
  };

  config = lib.mkIf cfg.enable {
    # mounting preferences for BTRFS drives
    services.udisks2 = {
      enable = true;
      settings = {
        "mount_options.conf" = {
          defaults = {
            btrfs_defaults = "compress=zstd:3,noatime";
          };
        };
      };
    };

    # enable trim for mounted filesystems
    services.udev.extraRules = ''
      ACTION=="add|change", SUBSYSTEM=="scsi_disk", \
        ATTRS{idVendor}=="${bridge.vendor}", ATTRS{idProduct}=="${bridge.product}", \
        ATTR{provisioning_mode}="unmap"
    '';

    services.fstrim.enable = true;
  };
}
