{ pkgs, ... }:

{
  # Allow experimental features.
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # Set your time zone.
  time.timeZone = "America/Bahia";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "pt_BR.UTF-8";
    LC_IDENTIFICATION = "pt_BR.UTF-8";
    LC_MEASUREMENT = "pt_BR.UTF-8";
    LC_MONETARY = "pt_BR.UTF-8";
    LC_NAME = "pt_BR.UTF-8";
    LC_NUMERIC = "pt_BR.UTF-8";
    LC_PAPER = "pt_BR.UTF-8";
    LC_TELEPHONE = "pt_BR.UTF-8";
    LC_TIME = "pt_BR.UTF-8";
  };

  # Enable networking.
  networking.networkmanager.enable = true;
  networking.wireless.enable = true; # Enables wireless support via wpa_supplicant.

  networking.firewall = {
    enable = true;
    allowedUDPPorts = [ 5353 53317 ];
    allowedTCPPorts = [ 53317 ];
  };

  # Use fish as the default login shell.
  programs.fish.enable = true;
  programs.nix-ld.enable = true;

  # Define a user account. Don't forget to set a password with 'passwd'.
  users.users."nero" = {
    isNormalUser = true;
    description = "NeroNozaki";
    shell = pkgs.fish;
    extraGroups = [
      "networkmanager"
      "wheel"
      "input"
      "uinput"
    ];
  };
}
