{ pkgs, inputs, ... }:

let
    system = pkgs.stdenv.hostPlatform.system;
    unstable = import inputs.nixpkgs-unstable {
        inherit system;
    };
in
{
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
        unstable.noctalia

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

        # libraries
        libnotify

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
        luau-lsp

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
}
