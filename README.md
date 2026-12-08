configs

## Fresh machine
1. Install Nix: `curl -fsSL https://install.determinate.systems/nix | sh -s -- install`
2. `git clone <this repo> ~/.config/home-manager && cd ~/.config/home-manager`
3. `nix run` (or `just run`)

Add a tool: drop a `.nix` file in `modules/home/`; it is auto-imported.
