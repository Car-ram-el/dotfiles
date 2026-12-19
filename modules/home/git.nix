{ config, ... }:
let
  personal = {
    user.name = "Car-ram-el";
    user.email = "nityachi@gmail.com";
    core.hooksPath = ".git/hooks";
    alias.p = "push --no-verify";
  };
in
{
  home.shellAliases = {
    g = "git";
    lg = "lazygit";
  };

  # https://nixos.asia/en/git
  programs = {
    git = {
      enable = true;
      ignores = [ "*~" "*.swp" ];
      settings = {
        user.name = config.me.fullname;
        user.email = config.me.email;
        alias.ci = "commit";
        init.defaultBranch = "main";
        core.hooksPath = "/etc/git-guardian/hooks";
        # pull.rebase = "false";
      };
      includes = [
        { condition = "gitdir:~/bar-sides/"; contents = personal; }
        { condition = "gitdir:~/.config/home-manager/"; contents = personal; }
      ];
    };
    lazygit.enable = true;
  };

}
