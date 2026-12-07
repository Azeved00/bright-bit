{lib, config, pkgs, ...}: with lib;
let
    cfg = config.bright-bit.user.qt;
in
{
    imports = [ ];

    options.bright-bit.user.qt = {
        enable = mkEnableOption "Enable qt theme";
    };

    config = mkIf (cfg.enable) {
        qt = {
            enable = true;
            platformTheme.name = "gnome";
            style.name = "adwaita-dark";
        };
    };
}
