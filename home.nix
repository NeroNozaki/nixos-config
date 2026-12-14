{ config, pkgs, lib, inputs, ... }:

let
    dotfiles = "${config.home.homeDirectory}/.dotfiles";
    entries = builtins.attrNames (builtins.readDir (/. + "${dotfiles}/config"));
    create_symlink = path: config.lib.file.mkOutOfStoreSymlink path;

    universal_scripts = builtins.attrNames (builtins.readDir (/. + "${dotfiles}/universal-scripts"));

    system = pkgs.stdenv.hostPlatform.system;
    unstable = import inputs.nixpkgs-unstable {
        inherit system;
    };
in
{
    home.stateVersion = "26.11";

    home.sessionVariables = {
        EDITOR = "emacs";
    };

    home.packages = with pkgs; [
        # applications
        vim
        neovim
        librewolf
        ghostty
        tmux
        starship
        hyprlauncher
        emacs-pgtk
        rofi
        opencode
        gpu-screen-recorder
        gpu-screen-recorder-ui
        gpu-screen-recorder-notification
        inputs.helium.packages.${system}.default
        localsend
        spotifast
        zapfast
        vesktop
        steam
        vlc

        # graphical configuration applications
        hypridle
        hyprlock
        hyprpaper
        hyprpolkitagent
        hyprsunset
        noctalia

        # command line utilities
        wget
        curl
        git
        fastfetch
        tree
        ripgrep
        fd
        unzip
        fzf
        zoxide
        tealdeer
        jq
        nh
        rom
        nvd
        gh

        # development packages
        zig
        zls
        python3
        basedpyright
        lua-language-server
        stylua
        tree-sitter
        stdenv.cc
        gnumake
        ffmpeg
        nil
        nodejs

        # system control utilities
        gammastep
        brightnessctl
        pwvucontrol
        dunst
        wl-clipboard
        playerctl
        flameshot
        btop
        unstable.kanata
        networkmanagerapplet

        # fonts
        nerd-fonts.recursive-mono
        nerd-fonts.lilex
        nerd-fonts.symbols-only

        # random stuff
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
