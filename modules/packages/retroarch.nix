{ pkgs, ... }:

{
  my.packageSets.retroarch = 
  with pkgs; [
    # emulators retroarch
    (retroarch.withCores (cores: with cores; [
      fceumm          # NES
      snes9x          # SNES
      gambatte        # GB and GBC
      mgba            # gba
      beetle-psx-hw   # ps1
      genesis-plus-gx # sega genesis
    ]))
  ];
}
