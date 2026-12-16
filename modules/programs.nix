{ pkgs, ... }:
{
    # Enable hyprland
    programs.hyprland = {
        enable = true;
        xwayland.enable = true;
    };

    # Use fish as the default login shell.
    programs.fish.enable = true;

    programs.nix-ld.enable = true;

    programs.gpu-screen-recorder = {
        enable = true;
        ui.enable = true;
    };
}
