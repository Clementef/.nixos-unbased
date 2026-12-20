{ pkgs, ... }:

{
  # Some programs need SUID wrappers, can be configured further or are
  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    vim
    git
    wget
    htop
    lf
    tree
    tmux
    zip
    unzip
    findutils
    coreutils
    lm_sensors
    usbutils
    pciutils
    parted
  ];

  # Install firefox.
  programs.firefox.enable = true;

  # locate utility
  services.locate = {
    enable = true;
    package = pkgs.mlocate;
  };

}
