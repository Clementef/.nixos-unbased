{
  imports = [
    ./bootloader.nix
    ./locale.nix
    ./nix_options.nix

    # packages
    ./packages

    # togglable modules
    ./togglable/audio.nix
    ./togglable/auto_rotate.nix
    ./togglable/bluetooth.nix
    ./togglable/desktop.nix
    ./togglable/external_storage.nix
    ./togglable/networking.nix
    ./togglable/printing.nix
    ./togglable/scanning.nix

    # users
    ./users/main.nix
    ./users/test.nix
  ];
}
