# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, ... }:

let
  # from `lsusb`: ID vendor:product
  bridge = { vendor = "174c"; product = "55aa"; };
in {
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "laptop"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "America/Los_Angeles";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_US.UTF-8";
    LC_IDENTIFICATION = "en_US.UTF-8";
    LC_MEASUREMENT = "en_US.UTF-8";
    LC_MONETARY = "en_US.UTF-8";
    LC_NAME = "en_US.UTF-8";
    LC_NUMERIC = "en_US.UTF-8";
    LC_PAPER = "en_US.UTF-8";
    LC_TELEPHONE = "en_US.UTF-8";
    LC_TIME = "en_US.UTF-8";
  };

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
  };

  services.printing = {
    enable = true;
    drivers = with pkgs; [
      cups-filters
      cups-browsed
    ];
  };

  # Enable sound with pipewire.
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # If you want to use JACK applications, uncomment this
    #jack.enable = true;

    # use the example session manager (no others are packaged yet so this is enabled by default,
    # no need to redefine it in your config for now)
    #media-session.enable = true;
  };

  # auto rotation
  hardware.sensor.iio.enable = true;

  # bluetooth support
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
    settings = {
      General = {
        # Shows battery charge of connected devices on supported
        # Bluetooth adapters. Defaults to 'false'.
        Experimental = true;
        # When enabled other devices can connect faster to us, however
        # the tradeoff is increased power consumption. Defaults to
        # 'false'.
        FastConnectable = false;
      };
      Policy = {
        # Enable all controllers when they are found. This includes
        # adapters present on start as well as adapters that are plugged
        # in later on. Defaults to 'true'.
        AutoEnable = true;
      };
    };
  };

  # Enable the X11 windowing system.
  # You can disable this if you're only using the Wayland session.
  services.xserver.enable = false;

  # Enable touchpad support (enabled default in most desktopManager).
  # services.xserver.libinput.enable = true;

  # needed for libimobiledevice iphone connection
  services.usbmuxd.enable = true;

  # kde plasma
  services.desktopManager.plasma6.enable = true;

  environment.plasma6.excludePackages = with pkgs; [
    kdePackages.kate
    kdePackages.discover
    kdePackages.qrca
    kdePackages.okular
  ];

  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
    settings = {
      Users = {
        HideUsers = "test";
      };
    };
  };

  security.polkit.enable = true;
  xdg.portal = {
    enable = true;
    wlr.enable = true; # Wayland compositor portal support
  };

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

  users.users.test = {
    isNormalUser = true;
    description = "test";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [
      mullvad-browser
      alacritty
      qbittorrent
      veracrypt
      vlc
      keepassxc
      neovim
      lazygit
      # download manager
      uget
      kdePackages.kdenlive
      digikam
    ];
  };


  nixpkgs.config.permittedInsecurePackages = [
    "electron-39.8.10"
  ];

  services.mullvad-vpn = {
    enable = true;
    package = pkgs.mullvad-vpn;
  };

  # Install firefox.
  programs.firefox.enable = true;

  # locate utility
  services.locate.enable = true;
  services.locate.package = pkgs.mlocate;

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    vim
    git
    wget
    fzf
    htop
    lf
    tree
    tmux
    zip
    unzip
    findutils
    coreutils
    wl-clipboard
    wayland-utils # Wayland utilities
  ];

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

  fonts = {
    fontDir.enable = true;
    packages = with pkgs; [
      nerd-fonts.hack
    ];
  };
  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "25.11"; # Did you read the comment?

  # enable flakes
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
}
