{ ... }:

{
  # This value defines the first version of NixOS you have installed on this
  # machine and is used to maintain compatibility with application data
  # created on older NixOS versions. Do not change it without reading the
  # options documentation.
  system.stateVersion = "26.05";

  networking.hostName = "snowflake";

  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
}
