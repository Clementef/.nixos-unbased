{ pkgs, ... }:

{
  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.main = {
    isNormalUser = true;
    uid = 1000;
    home = "/home/main";
    description = "main";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [
      obsidian
      anki
      mullvad-browser
      discord
      bitwarden-desktop
      # libreoffice and dictionary
      libreoffice-qt
      hunspell
      hunspellDicts.en_US
      # terminal emulator
      alacritty
      qbittorrent
      veracrypt
      R
      python315
      # emulators retroarch
      (retroarch.withCores (cores: with cores; [
        fceumm          # NES
        snes9x          # SNES
        gambatte        # GB and GBC
        mgba            # gba
        beetle-psx-hw   # ps1
        pcsx2           # ps2 LRPS2
        genesis-plus-gx # sega genesis
      ]))
      # music
      yt-dlp
      audacity
      # KDE
      kdePackages.kclock
      kdePackages.kcolorchooser
      kdePackages.kdenlive
      kdePackages.arianna #ereader
      vlc
      keepassxc
      # runescape
      # bolt-launcher
      # runelite
      # neovim
      neovim
      tree-sitter
      gcc
      lazygit
      ripgrep
      fd
      gnumake
      libgcc
      go
      lm_sensors
      # download manager
      uget
      # diagnostic utilities
      usbutils
      pciutils
      cryptomator
      # BTRFS partition tools
      parted
      btrfs-progs
      compsize
      poppler-utils # pdf tools
      imagemagick # image tools
      # iphone connection
      libimobiledevice
      ifuse
    ];
  };

  # needed for libimobiledevice iphone connection
  services.usbmuxd.enable = true;

}
