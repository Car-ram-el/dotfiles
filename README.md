configs

## Fresh machine
1. Install Nix: `curl -fsSL https://install.determinate.systems/nix | sh -s -- install`
2. `git clone <this repo> ~/.config/home-manager && cd ~/.config/home-manager`
3. Restore the age key from the password manager to `~/.config/age/key.txt` (`chmod 600`)
4. `nix run` (or `just run`)

Add a tool: drop a `.nix` file in `modules/home/`; it is auto-imported.

## Secrets (agenix)

```
secrets/env.age  (ciphertext, in git)        ~/.config/age/key.txt (never in git)
        │                                              │
        └──► launchd activate-agenix, at login and on `nix run`
               decrypts to $(getconf DARWIN_USER_TEMP_DIR)/agenix/env (0400)
               symlinks ~/.config/secrets/env ──► it
                    │
                    ├──► zsh sources it (modules/home/env.nix) → $JENKINS_API_TOKEN etc.
                    └──► launchd agents source it (modules/home/remembrall.nix)
```

- Wiring: `flake.nix` (agenix input), `modules/home/env.nix` (identity, secrets, paths, zsh).
- Recipients and the list of secrets with where to regenerate each: `agenix-rules.nix`.
- View: `agenix -d secrets/env.age`. Edit: `agenix -e secrets/env.age` (decrypts to $EDITOR, re-encrypts on save), then `nix run`; new shells pick it up. Works from any directory: `agenix` on PATH is a wrapper that runs at the repo root with `-i ~/.config/age/key.txt`.
- Add a secret file: `agenix -e secrets/<name>.age` after listing it in `agenix-rules.nix`, then add `age.secrets.<name>` in `env.nix`.
- Projects read env vars (`$NAME`), never the file. Only non-shell callers (launchd, cron) source `~/.config/secrets/env`.
- Lost key = lost secrets: back up `key.txt`; rotating means re-encrypting every `.age` file.
