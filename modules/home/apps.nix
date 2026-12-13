{ pkgs, ... }:
{
  targets.darwin.linkApps.enable = false;
  targets.darwin.copyApps.enable = true;
  targets.darwin.copyApps.enableChecks = false;
  
  home.packages = [ pkgs.maccy ];

  # reload window= cmd shft ,
  programs.ghostty = {
    enable = true;
    package = pkgs.ghostty-bin;
    settings = {
      font-family = "JetBrains Mono";
      font-size = 14;
      theme = "Spacedust";
      # theme = "Gruvbox Material";
      mouse-hide-while-typing = true;
      window-decoration = true;
      background-blur-radius = 20;
      macos-option-as-alt = true;
      keybind = [ 
        "cmd+m=text:\\x1bm"
        "global:ctrl+s=toggle_quick_terminal"
      ];
    };
  };

  targets.darwin.defaults."org.p0deje.Maccy" = {
    historySize = 900;
    searchMode = "fuzzy";
  };
}
