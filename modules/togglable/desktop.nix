{ config, lib, pkgs, ... }:

let
  cfg = config.my.desktop;
in
{
  options.my.desktop = {
    enable = lib.mkEnableOption "kde plasma desktop environment";
  };

  config = lib.mkIf cfg.enable {
    # Enable the X11 windowing system.
    # You can disable this if you're only using the Wayland session.
    services.xserver.enable = false;

    # Enable touchpad support (enabled default in most desktopManager).
    # services.xserver.libinput.enable = true;

    # kde plasma and default display manager
    services = {
      desktopManager.plasma6.enable = true;
      displayManager.plasma-login-manager.enable = true;
    };

    environment.plasma6.excludePackages = with pkgs; [
      kdePackages.kate # kde IDE
      kdePackages.discover # kde software store
      kdePackages.qrca # kq code scanner
      kdePackages.okular # kde pdf viewer
    ];

    environment.systemPackages = with pkgs; [
      # KDE
      kdePackages.kclock
      kdePackages.kcolorchooser
      # wayland
      wl-clipboard
      wayland-utils # Wayland utilities
    ];

    # also exclude kde personal information manager packages
    programs.kde-pim.enable = false;

    fonts = {
      fontDir.enable = true;
      packages = with pkgs; [
        nerd-fonts.hack
      ];
    };
  };
}
