{ config, lib, ... }:

let
  cfg = config.my.autoRotate;
in
{
  options.my.autoRotate = {
    enable = lib.mkEnableOption "automatic screen rotation";
  };

  config = lib.mkIf cfg.enable {
    # auto rotation
    hardware.sensor.iio.enable = true;
  };
}
