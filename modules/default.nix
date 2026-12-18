{ ... }:

{
  imports = [
    ./base.nix
    ./hardware.nix
    ./desktop.nix
    ./services.nix
    ./packages.nix
    ./compat.nix
  ];
}
