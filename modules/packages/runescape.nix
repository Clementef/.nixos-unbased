{ pkgs, ... }:

{
  my.packageSets.runescape = 
  with pkgs; [
    bolt-launcher
    runelite
  ];
}

