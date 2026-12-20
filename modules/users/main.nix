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
      libreoffice-qt-stable
      hunspell
      hunspellDicts.en_US
      # terminal emulator
      alacritty
      qbittorrent
      veracrypt
      # programming
      R
      python3
      go
      # emulators retroarch
      (retroarch.withCores (cores: with cores; [
        fceumm          # NES
        snes9x          # SNES
        gambatte        # GB and GBC
        mgba            # gba
        beetle-psx-hw   # ps1
        genesis-plus-gx # sega genesis
      ]))
      # music
      yt-dlp
      audacity
      vlc
      keepassxc
      # runescape
      # bolt-launcher
      # runelite
      neovim
      tree-sitter # required for neovim-treesitter
      gcc # required for tree-sitter
      lazygit
      ripgrep
      fd # find alternative
      # download manager
      uget
      # BTRFS partition tools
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
