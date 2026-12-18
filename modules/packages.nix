{ inputs, pkgs, ... }:

{
  nixpkgs = {
    config.allowUnfree = true;
    overlays = [
      (import ../overlays/unstable.nix { inherit inputs; })
    ];
  };

  # System-wide packages. User-facing applications, CLI tools and dev
  # packages live in home/nero/packages.nix.
  environment.systemPackages = with pkgs; [
    # session / portal integration
    xdg-desktop-portal-hyprland

    # fonts and cursors (system-wide)
    font-awesome
    bibata-cursors
  ];
}
