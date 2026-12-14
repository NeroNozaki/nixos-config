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
    home.stateVersion = "26.11";
    # programs.fish = {
    #     shellAliases = {
    #         btw = "echo I use nixos, btw";
    #     };
    # };

    home.packages = with pkgs; [
        nil
        nodejs
        nerd-fonts.recursive-mono
        nerd-fonts.lilex
        nerd-fonts.symbols-only
        gh
        inputs.helium.packages.${system}.default
        nh
        rom
        nvd
        localsend
        spotifast
        zapfast
        vesktop

        # random bullshit
        cowsay
        cmatrix
        asciiquarium-transparent
        cava
    ];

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
