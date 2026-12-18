{ pkgs, ... }:

{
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
}
