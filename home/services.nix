{ config, pkgs, ... }:

{
    # Every Emacs rebuild gets a new /nix/store path, which invalidates the
    # native-compile (.eln) cache. This rebuilds the cache for the current
    # build in the background at login, and prunes caches for old builds.
    systemd.user.services.emacs-eln-warm = {
        Unit = {
            Description = "Rebuild Emacs native-comp cache for the current build";
        };
        Service = {
            Type = "oneshot";
            ExecStart = "${config.home.homeDirectory}/.local/bin/emacs-eln-warm";
            Environment = [
                "EMACS=${pkgs.emacs-pgtk}/bin/emacs"
                "EMACS_ELN_JOBS=2"
            ];
            Nice = 19;
            IOSchedulingClass = "idle";
        };
        Install.WantedBy = [ "default.target" ];
    };
}
