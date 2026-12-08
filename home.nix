{ config, pkgs, lib, inputs, ... }:

let
    dotfiles = "${config.home.homeDirectory}/.dotfiles";
    entries = builtins.attrNames (builtins.readDir (/. + "${dotfiles}/config"));
    create_symlink = path: config.lib.file.mkOutOfStoreSymlink path;

    universal_scripts = builtins.attrNames (builtins.readDir (/. + "${dotfiles}/universal-scripts"));
in
{
    # home.username = "nero";
    # home.homeDirectory = "/home/nero";
    home.stateVersion = "26.05";
    # programs.fish = {
    #     shellAliases = {
    #         btw = "echo I use nixos, btw";
    #     };
    # };

    xdg.configFile = lib.genAttrs entries (name: {
        source = create_symlink "${dotfiles}/config/${name}";
        recursive = false;
    });

    home.file = {
        ".gitconfig".source = create_symlink "${dotfiles}/.gitconfig";
    };

    home.packages = with pkgs; [
        nil
        nodejs
        nerd-fonts.recursive-mono
        nerd-fonts.lilex
    ];
}
