{
    # sddm display manager (redundant)
    services.displayManager.sddm = {
        enable = true;
        wayland = {
            enable = true;
            compositor = "kwin";
        };

        settings.Theme = {
            CursorTheme = "Bibata-Modern-Ice";
            CursorSize = 24;
        };
    };
    systemd.services.display-manager.environment.QT_MEDIA_BACKEND = "ffmpeg";
    systemd.services.display-manager.environment.XCURSOR_PATH = "/run/current-system/sw/share/icons";
    # services.desktopManager.plasma6.enable = true;
    services.displayManager.defaultSession = "hyprland";
}
