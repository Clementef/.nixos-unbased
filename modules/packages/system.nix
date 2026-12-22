{ pkgs, ... }:

{
  # Some programs need SUID wrappers, can be configured further or are
  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    vim # text editor
    git # version control
    wget # cli network downloader
    htop # tui process viewer
    lf # tui file manager
    tree # list directories in tree format
    tmux # terminal multiplexer
    zip unzip # zip utilities
    findutils # GNU find utilities
    coreutils # GNU core utilities
    lm_sensors # sensors information
    usbutils # lsusb
    parted # partition manager
    ripgrep # grep alternative, telescope dependency
    fd # find alternative, telescope dependency
  ];

  # Install firefox.
  programs.firefox.enable = true;

  # locate utility
  services.locate = {
    enable = true;
    package = pkgs.mlocate;
  };

  # enable fzf autocomplete for shell
  programs.fzf = {
    fuzzyCompletion = true;
    keybindings = true;
  };

  # make fd the default for fzf autocomplete
  environment.variables = {
    FZF_DEFAULT_COMMAND = "fd --type f --hidden --exclude .git";
    FZF_CTRL_T_COMMAND = "fd --type f --hidden --exclude .git";
    FZF_ALT_C_COMMAND = "fd --type d --hidden --exclude .git";
  };
}
