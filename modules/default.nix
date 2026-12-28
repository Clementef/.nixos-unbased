{
  imports = [
    ./bootloader.nix
    ./locale.nix
    ./nix_options.nix

    # package sets
    ./packages

    # togglable modules
    ./togglable

    # users
    ./users
  ];
}
