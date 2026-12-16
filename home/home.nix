{ config, pkgs, lib, inputs, ... }:

let
    dotfiles = "${config.home.homeDirectory}/.dotfiles";
    entries = builtins.attrNames (builtins.readDir (/. + "${dotfiles}/config"));
    create_symlink = path: config.lib.file.mkOutOfStoreSymlink path;

    universal_scripts = builtins.attrNames (builtins.readDir (/. + "${dotfiles}/universal-scripts"));

in
{
    imports = [
        ./packages.nix
        ./services.nix
    ];

    home.stateVersion = "26.11";

    home.sessionVariables = {
        EDITOR = "emacs";
    };


    xdg.configFile = lib.genAttrs entries (name: {
        source = create_symlink "${dotfiles}/config/${name}";
        recursive = false;
    });

    home.file =
        {
            ".gitconfig".source = create_symlink "${dotfiles}/.gitconfig";
            ".face".source = create_symlink "${dotfiles}/.face";
            ".bashrc".source = create_symlink "${dotfiles}/.bashrc";
        }

        //

        builtins.listToAttrs (map (script: {
            name = ".local/bin/${script}";
            value = {
                source = /. + "${dotfiles}/universal-scripts/${script}";
            };
        }) universal_scripts);
}
