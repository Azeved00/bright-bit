{lib, config, ...}: with lib;
let
    cfg = config.bright-bit.user.librewolf;
in
{
    imports = [ ];

    options.bright-bit.user.librewolf = {
        enable = mkEnableOption "Enable librewolf theme";
        profile = mkOption {
            description = "Profile to activate librewolf theme in";
            type = types.str;
            default = "default";
        };
    };

    config = mkIf (cfg.enable && config.programs.librewolf.enable) {
        programs.librewolf = {
            profiles."${cfg.profile}" = {
                userChrome =  builtins.readFile ./userChrome.css;
                userContent = builtins.readFile ./userContent.css;
                settings = {
                    "browser.theme.content-theme" = 0;
                    "browser.theme.toolbar-theme" = 0;
                    "sidebar.tools.open" = false;
                };
                extraConfig = ''
                  user_pref("toolkit.legacyUserProfileCustomizations.stylesheets", true);
                '';
            };
        };
    };
}
