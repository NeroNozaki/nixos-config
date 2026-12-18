{ ... }:

{
  imports = [
    ./packages.nix
    ./services.nix
    ./dotfiles.nix
    ./autostart.nix
  ];

  home.stateVersion = "26.11";

  home.sessionVariables = {
    EDITOR = "emacs";
  };
}
