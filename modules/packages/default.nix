{ config, lib, ... }:

{
  # list of available package sets
  imports = [
    # package sets
    ./encryption.nix
    ./graphical.nix
    ./iphone.nix
    ./media.nix
    ./programming.nix
    ./retroarch.nix
    ./runescape.nix
    ./system.nix # included by default
  ];

  # define a package set
  options.my.packageSets = lib.mkOption {
    type = lib.types.attrsOf (lib.types.listOf lib.types.package);
    default = { };
  };

  # define sets used by a specific user
  options.my.users = lib.mkOption {
    type = lib.types.attrsOf (
      lib.types.submodule {
        options.userPackageSets = lib.mkOption {
          type = lib.types.listOf (lib.types.enum (lib.attrNames config.my.packageSets));
          default = [ ];
        };
      }
    );
    default = { };
  };

  # join requested package sets for each user
  config.users.users = lib.mapAttrs (name: u: {
    packages = lib.concatMap (s: config.my.packageSets.${s}) u.userPackageSets;
  }) config.my.users;
}
