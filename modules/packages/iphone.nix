{ pkgs, ... }:

{
  my.packageSets.iphone = 
  with pkgs; [
    # iphone connection
    libimobiledevice
    ifuse
  ];
}

# NOTE
# needed for libimobiledevice iphone connection
# put in user file
# services.usbmuxd.enable = true;
