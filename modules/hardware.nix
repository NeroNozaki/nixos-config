{ pkgs, ... }:

{
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };

  hardware.uinput.enable = true;

  hardware.graphics = {
    enable = true;
    extraPackages = with pkgs; [
      intel-media-driver
    ];
  };
  environment.sessionVariables.LIBVA_DRIVER_NAME = "iHD";

  fileSystems."/mnt/HD" = {
    device = "/dev/disk/by-uuid/636492bf-8658-422c-bad4-b36f7bcdd30e";
    fsType = "ext4";
  };
}
