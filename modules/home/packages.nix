{ pkgs, ... }:
{
  # Nix packages to install to $HOME
  #
  # Search for packages here: https://search.nixos.org/packages
  home.packages = with pkgs; [
    omnix

    # Unix tools
    ripgrep # Better `grep`
    fd
    sd
    tree
    gnumake
    just # Command runner for the justfile
    python3 # real python on PATH; Apple's /usr/bin stub fails under nix devshell DEVELOPER_DIR
    tree-sitter # CLI used by nvim-treesitter to build parsers

    # Nix dev
    cachix
    nil # Nix language server
    nix-info
    nixpkgs-fmt


    # On ubuntu, we need this less for `man home-configuration.nix`'s pager to
    # work.
    less

    ghc
    cabal-install
    haskell-language-server
    haskellPackages.hoogle

    gitleaks
    pkg-config
    postgresql
    nodejs
  ];

  # Programs natively supported by home-manager.
  # They can be configured in `programs.*` instead of using home.packages.
  programs = {
    # Better `cat`
    bat.enable = true;
    # Type `<ctrl> + r` to fuzzy search your shell history
    fzf.enable = true;
    jq.enable = true;
    # Install btop https://github.com/aristocratos/btop
    btop.enable = true;
    # Tmate terminal sharing.
    tmate = {
      enable = true;
      #host = ""; #In case you wish to use a server other than tmate.io
    };
    tmux = {
      enable = true;
      mouse = true;
      escapeTime = 0; # else nvim waits ~0.5s after <Esc>
      historyLimit = 50000;
      baseIndex = 1;
      terminal = "tmux-256color"; # default "screen" has 8 colours: autosuggestions grey shows as white
      prefix = "M-m"; # Ghostty sends ESC m on cmd+m (apps.nix)
      extraConfig = ''
        set -g renumber-windows on
        bind | split-window -h -c "#{pane_current_path}"
        bind - split-window -v -c "#{pane_current_path}"
        bind c new-window -c "#{pane_current_path}"
      '';
      plugins = with pkgs.tmuxPlugins; [
        resurrect
        {
          plugin = continuum; # keep LAST: it hooks status-right for autosave
          extraConfig = ''
            set -g @continuum-restore 'on'
            set -g @continuum-save-interval '15'
          '';
        }
      ];
    };
  };

  home.shellAliases = {
    cat = "bat --paging=never";
    v = "nvim .";
  };
}
