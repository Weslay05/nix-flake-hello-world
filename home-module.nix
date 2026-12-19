{ self, config, lib, pkgs, ... }:

let
  cfg = config.programs.hello-project;
in {
  options.programs.hello-project = {
    enable = lib.mkEnableOption "Hello Project";

    package = lib.mkOption {
      type = lib.types.package;
      # default = cfg.package; Calling yourself is illegal
      description = "Package for Hello Project.";
    };
  };

  config = lib.mkIf cfg.enable {
    home.packages = [
      cfg.package
    ];

    programs.home-manager.enable = true;

    #systemd.user.services.hello-project = {
    #  Unit = {
    #    Description = "Hello Project";
    #    PartOf = [ "graphical-session.target" ];
    #    After = [ "graphical-session.target" ];
    #  };
    #  Service = {
    #    ExecStart = "${cfg.package}/bin/hello-project";
    #    Restart = "on-failure";
    #  };
    #  Install.WantedBy = [ "graphical-session.target" ];
    #};

  };
}
