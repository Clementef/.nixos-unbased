{
  imports = [
    ./bootloader.nix
    ./locale.nix
    ./networking.nix
    ./printing.nix
    ./audio.nix
    ./desktop.nix
    ./external_storage.nix
    ./bluetooth.nix
    ./packages.nix
    ./nix_options.nix
    ./auto_rotation.nix

    # users
    ./users/main.nix
    ./users/test.nix
  ];
}
