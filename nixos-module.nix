{ config, lib, ... }:

let
  cfg = config.services.hello-project;
in {
  options.services.hello-project = {
    enable = lib.mkEnableOption "Hello Project";

    package = lib.mkOption {
      type = lib.types.package;
      # default = cfg.package; Calling yourself is illegal
      description = "Package for Hello Project.";
    };
  };

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [
      cfg.package
    ];

    #systemd.services.hello-project
    #systemd.user.services.hello-project = {
    #  description = "Hello Project";
    #  
    #  wantedBy = [ "graphical-session.target" ];
    #  partOf = [ "graphical-session.target" ];
    #  after = [ "graphical-session.target" ];
    #  
    #  serviceConfig = {
    #    ExecStart = "${cfg.package}/bin/hello-project";
    #    Restart = "on-failure";
    #  };
    #};

  };
}
