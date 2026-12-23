{ config, lib, ... }:
let
  cfg = config.ingon.home-modules.git;
in
{
  options.ingon.home-modules.git = {
    enable = lib.mkEnableOption "home-manager git config" // {
      default = true;
    };

    email = lib.mkOption {
      type = lib.types.str;
      description = "git config user.email";
    };

    name = lib.mkOption {
      type = lib.types.str;
      description = "git config user.name";
    };
  };

  config = lib.mkIf cfg.enable {
    programs.git = {
      enable = true;
      settings = {
        user = {
          email = cfg.email;
          name = cfg.name;
        };
        rerere.enabled = true;
        init.defaultBranch = "main";
      };
    };

    programs.diff-so-fancy = {
      enable = true;
      enableGitIntegration = true;
    };
  };
}
