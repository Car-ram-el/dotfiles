{ config, pkgs, ... }:
let
  home = config.home.homeDirectory;
in
{
  launchd.agents.remembrall = {
    enable = true;
    config = {
      ProgramArguments = [ "${home}/.local/bin/remembrall" ];
      # config.json is read relative to the working directory
      WorkingDirectory = "${home}/bar-sides/remembrall";
      RunAtLoad = true;
      KeepAlive = true;
      EnvironmentVariables.PATH = "${pkgs.terminal-notifier}/bin:${home}/.nix-profile/bin:/usr/bin:/bin";
      StandardErrorPath = "${home}/Library/Logs/remembrall.err.log";
    };
  };
}
