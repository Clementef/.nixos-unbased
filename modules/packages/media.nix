{ pkgs, ... }:

{
  my.packageSets.media = 
  with pkgs; [
    # music
    yt-dlp # youtube downloader
    vlc # video player
    audacity # audio editor
    kdePackages.kdenlive # video editor
    kdePackages.arianna # ereader
    kdePackages.elisa # music and radio player
    digikam # photo library manager
  ];
}

