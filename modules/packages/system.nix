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
    parted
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
