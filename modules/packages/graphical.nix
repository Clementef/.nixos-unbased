{ pkgs, ... }:

{
  my.packageSets.graphical = 
  with pkgs; [
    # libreoffice and dictionary
    libreoffice-qt-stable
    hunspell
    hunspellDicts.en_US
    alacritty # terminal emulator
    qbittorrent # torrent manager
    anki # flashcards
    mullvad-browser # anti-finterprinting browser
    uget # download manager
    bitwarden-desktop # password manager
  ];
}
