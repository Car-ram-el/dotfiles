{ lib, ... }:
{
  home.sessionPath = [ "$HOME/.local/bin" ];

  programs = {
    # on macOS you probably don't need this
    bash = {
      enable = true;
      initExtra = ''
        # Custom bash profile goes here
      '';
    };

    # For macOS's default shell.
    zsh = {
      enable = true;
      autosuggestion.enable = true;
      syntaxHighlighting.enable = true;
      enableCompletion = true;
      envExtra = ''
        # Custom ~/.zshenv goes here
      '';
      profileExtra = ''
        # Custom ~/.zprofile goes here
      '';
      loginExtra = ''
        # Custom ~/.zlogin goes here
      '';
      logoutExtra = ''
        # Custom ~/.zlogout goes here
      '';
    };

    # Type `z <pat>` to cd to some directory
    zoxide.enable = true;

    starship = {
      enable = true;
      settings = {
        add_newline = false;

        palette = "spacedust_calm";

        palettes = {
          spacedust_calm = {
            dir = "#62b6a8";
            branch = "#9a7b6c";
            state = "#d98a4e";
            duration = "#6e5346";
            ok = "#ecf0c1";
            err = "dimmed red";
            vim = "#4a9d8f";
          };
          gruvbox_warm_calm = {
            dir = "#a9b665";
            branch = "#b8a994";
            state = "#e3b268";
            duration = "#928374";
            ok = "#d4be98";
            err = "#cc241d";
            vim = "#b57614";
          };
          gruvbox_almond = {
            dir = "#e8bc8a";
            branch = "#bca992";
            state = "#e3a65e";
            duration = "#928374";
            ok = "#e2b866";
            err = "#c45c4b";
            vim = "#89b482";
          };
        };

        format = lib.concatStrings [
          "$directory"
          "$git_branch"
          "$git_state"
          "$git_status"
          "$cmd_duration"
          "$character"
        ];

        directory = {
          style = "bold dir";
        };

        git_branch = {
          style = "branch";
          format = "[$branch]($style) ";
        };

        git_state = {
          style = "state";
        };

        git_status = {
          format = "([(*$conflicted$untracked$modified$staged$renamed$deleted)](soft_amber) )([($ahead_behind$stashed)]($style) )";
          style = "dir";
          conflicted = "";
          untracked = "";
          modified = "";
          staged = "";
          renamed = "";
          deleted = "";
          stashed = "≡";
        };

        cmd_duration = {
          style = "duration";
          format = "[$duration]($style) ";
        };

        character = {
          success_symbol = ''[\$](ok)'';
          error_symbol = ''[\$](err)'';
          vimcmd_symbol = ''[\$](vim)'';
        };
      };
    };
  };
}
