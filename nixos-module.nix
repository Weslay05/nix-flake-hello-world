{ config, lib, pkgs, ... }:

let
  cfg = config.services.hello-project;
in {
  options.services.hello-project = {
    enable = lib.mkEnableOption "Hello Project";

    package = lib.mkOption {
      type = lib.types.package;
      default = cfg.package;
      description = "Package for Hello Project.";
    };
  };

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [ cfg.package ];

    #systemd.services.illogical-impulse
    #systemd.user.services.illogical-impulse = {
    #  Unit = {
    #    Description = "Illogical Impulse Quickshell";
    #    PartOf = [ "graphical-session.target" ];
    #    After = [ "graphical-session.target" ];
    #  };
    #  Service = {
    #    ExecStart = "${cfg.package}/bin/illogical-impulse";
    #    Restart = "on-failure";
    #  };
    #  Install.WantedBy = [ "graphical-session.target" ];
    #};

  };
}
