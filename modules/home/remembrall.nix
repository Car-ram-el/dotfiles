{ config, ... }:
let
  home = config.home.homeDirectory;
  env = config.age.secrets.env.path;
in
{
  launchd.agents.remembrall = {
    enable = true;
    config = {
      # tokens come from the agenix env file; until it is decrypted at login KeepAlive retries
      ProgramArguments = [ "/bin/sh" "-c" ". \"${env}\" && exec ${home}/.local/bin/remembrall" ];
      # config.json is read relative to the working directory
      WorkingDirectory = "${home}/bar-sides/remembrall";
      RunAtLoad = true;
      KeepAlive = true;
      # pkgs.terminal-notifier is 2.0.0, which hangs here; this link is a GC root to 3.1.0:
      # nix build nixpkgs#terminal-notifier -o ~/.local/state/remembrall-notifier
      EnvironmentVariables.PATH = "${home}/.local/state/remembrall-notifier/bin:${home}/.nix-profile/bin:/usr/bin:/bin";
      StandardErrorPath = "${home}/Library/Logs/remembrall.err.log";
    };
  };
}
