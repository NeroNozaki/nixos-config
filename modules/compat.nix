{ pkgs, lib, ... }:

let
  # Fonts live in the dotfiles repo and are exposed through the standard
  # Unix font locations below.
  fonts = "/home/nero/.dotfiles/.fonts";
  icons = "/home/nero/.dotfiles/icons";

  # Standard Unix paths assumed by the shared dotfiles.  On non-NixOS
  # systems these exist natively; NixOS gets this compatibility layer.
  links = {
    "/usr/bin/fish" = "/run/current-system/sw/bin/fish";
    "/usr/bin/bash" = "/run/current-system/sw/bin/bash";
    "/bin/bash" = "/run/current-system/sw/bin/bash";
    "/usr/bin/lesspipe" = "${pkgs.lesspipe}/bin/lesspipe.sh";
    "/usr/bin/tput" = "/run/current-system/sw/bin/tput";
    "/usr/bin/xdg-open" = "/run/current-system/sw/bin/xdg-open";

    "/usr/share/icons" = "/run/current-system/sw/share/icons";
    "/usr/share/bash-completion" = "${pkgs.bash-completion}/share/bash-completion";
    "/usr/share/fonts" = fonts;
    "/usr/share/hypr"   = "/run/current-system/sw/share/hypr";

    "/home/nero/.fonts" = fonts;
    "/home/nero/.local/share/fonts" = fonts;
    "/home/nero/.local/share/icons" = icons;
  };

  mkLinks = lib.concatStrings (lib.mapAttrsToList
    (path: target: ''
      mkdir -p ${lib.escapeShellArg (builtins.dirOf path)}
      ln -sfn ${lib.escapeShellArg target} ${lib.escapeShellArg path}
    '')
    links);
in
{
  environment.systemPackages = with pkgs; [
    lesspipe
    bash-completion
  ];

  # Applied on every boot and every `nixos-rebuild switch`, so the links
  # are created immediately instead of waiting for a tmpfiles restart.
  system.activationScripts.compatUnixPaths = {
    deps = [ "users" ];
    text = ''
      # Standard Unix paths expected by the shared dotfiles.
      mkdir -p /usr/share
      install -d -m 0755 -o nero -g users /home/nero/.local /home/nero/.local/share
    '' + mkLinks;
  };
}
