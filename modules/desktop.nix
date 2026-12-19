{ pkgs, ... }:

{
  # Enable Hyprland and desktop utilities.
  programs.hyprland = {
    enable = true;
    xwayland.enable = true;
  };

  programs.gpu-screen-recorder = {
    enable = true;
    ui.enable = true;
  };

  programs.qylock = {
    enable = true;
    theme = "dog-samurai";
    quickshell.enable = false;
  };

  stylix.cursor = {
    package = pkgs.bibata-cursors;
    name = "Bibata-Modern-Classic";
    size = 24;
  };

  # SDDM display manager.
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
  services.displayManager.defaultSession = "hyprland";

  # X11 keymap (X11 itself is disabled; the session is Wayland).
  services.xserver.enable = false;
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  environment.sessionVariables = {
    XKB_CONFIG_ROOT = "${pkgs.xkeyboard_config}/etc/X11/xkb";
    GTK_USE_PORTAL = "1";
    PIPEWIRE_CONFIG_DIR = "${pkgs.pipewire}/share/pipewire";
  };

  # xdg-mime settings.
  xdg.mime = {
    enable = true;

    defaultApplications = {
      # Browser
      "text/html"              = "librewolf.desktop";
      "application/xhtml+xml"  = "librewolf.desktop";
      "x-scheme-handler/http"  = "librewolf.desktop";
      "x-scheme-handler/https" = "librewolf.desktop";

      # Files
      "inode/directory" = "dev.noctalia.luciole.desktop";
      "application/pdf" = "okularApplication_pdf.desktop";
      "text/plain"      = "org.kde.kate.desktop";

      # Images / media
      "image/png"  = "dev.noctalia.Noctalia.Annotator.desktop";
      "image/jpeg" = "dev.noctalia.Noctalia.Annotator.desktop";
      # "video/mp4"  = "mpv.desktop";
      # "audio/mpeg" = "mpv.desktop";
    };
  };

  xdg.portal.config.hyprland = {
    default = [ "hyprland" "gtk" ];
    "org.freedesktop.impl.portal.FileChooser" = [ "luciole" "gtk" ];
  };
}
