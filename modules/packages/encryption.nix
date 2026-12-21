{ pkgs, ... }:

{
  my.packageSets.encryption = 
  with pkgs; [
    keepassxc
    veracrypt
  ];
}


