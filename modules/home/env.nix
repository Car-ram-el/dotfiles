{ config, lib, ... }:
let
  secretNames = [ 
    "JIRA_API_TOKEN" 
    "BITBUCKET_TOKEN" 
    "GSHEET_WEBAPP_SECRET" 
  ];
  secretsFile = "${config.home.homeDirectory}/.config/secrets/env";
in
{
  # non-secrets
  home.sessionVariables = {
    EDITOR = "nvim";
    GSHEET_WEBAPP_URL = "https://script.google.com/a/macros/juspay.in/s/AKfycbwQhVDlw6KcINHD-NKVvEF7WjcXvu8d-LBZrXB5kuMgz6vCimuVSYeBQULWDeY6D2zM/exec";
  };

  # secrets outside the repo; only names tracked here
  programs.zsh.initContent = ''
    [ -f "${secretsFile}" ] && . "${secretsFile}"
  '';

  # generated from list
  home.file.".config/secrets/env.template".text =
    lib.concatMapStrings (n: "export ${n}=\n") secretNames;

  home.activation.checkSecrets = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    if [ -f "${secretsFile}" ]; then
      ( set +eu; . "${secretsFile}" >/dev/null 2>&1
        for n in ${lib.escapeShellArgs secretNames}; do
          [ -n "''${!n:-}" ] || echo "warning: $n not set in ${secretsFile}"
        done )
    else
      echo "warning: ${secretsFile} missing; copy env.template there (chmod 600)"
    fi
  '';
}
