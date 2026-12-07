{lib, config, pkgs, ...}: with lib;
let
    cfg = config.bright-bit.user.dconf;
in
{
    imports = [ ];

    options.bright-bit.user.dconf= {
        enable = mkEnableOption "Enable dconf theme";
    };

    config = mkIf (cfg.enable) {
        dconf.settings = {
            "org/gnome/desktop/interface" = {
                color-scheme = "prefer-dark";
            };
        };
    };
}



