{lib, config, pkgs, ...}: with lib;
let
    cfg = config.bright-bit.user.gtk;
in
{
    imports = [ ];

    options.bright-bit.user.gtk = {
        enable = mkEnableOption "Enable gtk theme";
    };

    config = mkIf (cfg.enable) {
        gtk = {
            enable = true;
            gtk4.theme = config.gtk.theme;
            theme = {
                name = "Adwaita-dark";
                package = pkgs.gnome-themes-extra;
            };
        };
    };
}
