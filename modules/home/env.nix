{ config, lib, ... }:
let
  # name -> where to get it; the template carries these as comments
  secrets = {
    JIRA_API_TOKEN = "Jira API token: https://id.atlassian.com/manage-profile/security/api-tokens";
    BITBUCKET_TOKEN = "Bitbucket token for the bitbucket MCP server in ~/.claude/.mcp.json";
    BITBUCKET_HTTPS_ACCESS_TOKEN = "Bitbucket HTTP access token, sent as Bearer: Bitbucket > avatar > Manage account > HTTP access tokens";
    GSHEET_WEBAPP_SECRET = "shared secret of the Apps Script webapp at GSHEET_WEBAPP_URL";
    JENKINS_API_TOKEN = "Jenkins API token for remembrall: Jenkins > your name > Security > API Token > Add new token";
  };
  secretsFile = "${config.home.homeDirectory}/.config/secrets/env";
in
{
  # non-secrets
  home.sessionVariables = {
    EDITOR = "nvim";
    GSHEET_WEBAPP_URL = "https://script.google.com/a/macros/juspay.in/s/AKfycbwQhVDlw6KcINHD-NKVvEF7WjcXvu8d-LBZrXB5kuMgz6vCimuVSYeBQULWDeY6D2zM/exec";

    # euler local dev
    LOGGING_VERSION = "V2";
    LOGGER_RAW_SQL = "true";
    DEV_POSTGRES_CONNECT_PORT = "5435";
    SHOULD_LOG_INCOMING_REQUEST = "False";
    IS_LOCAL_TESTING = "true";
    DEV_S3_UPLOAD_ENABLED = "True";
    API_ORDER_PORT = "8081";
    API_TXN_PORT = "8080";
    INTERNAL_RECON_RS_KEY = "dummy";
    INTERNAL_RECON_HOST_URL = "http://localhost:4000";
    DUMP_TYPE_RULES = "True";
  };

  # secrets outside the repo; only names tracked here
  programs.zsh.initContent = ''
    [ -f "${secretsFile}" ] && . "${secretsFile}"
  '';

  # generated from list
  home.file.".config/secrets/env.template".text =
    lib.concatStrings (lib.mapAttrsToList (n: hint: "# ${hint}\nexport ${n}=\n") secrets);

  home.activation.checkSecrets = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    if [ -f "${secretsFile}" ]; then
      ( set +eu; . "${secretsFile}" >/dev/null 2>&1
        for n in ${lib.escapeShellArgs (builtins.attrNames secrets)}; do
          [ -n "''${!n:-}" ] || echo "warning: $n not set in ${secretsFile}"
        done )
    else
      echo "warning: ${secretsFile} missing; copy env.template there (chmod 600)"
    fi
  '';
}
