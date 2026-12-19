{ flake, config, pkgs, ... }:
let
  inherit (flake.inputs) agenix;
  env = config.age.secrets.env.path;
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

    SHOULD_ADD_KVV2_KEY_IN_ROW = "False";
    THROW_KVv2_MISMATCH_ERROR = "False";
    THROW_ERROR_FOR_NO_KVv2_ON_CREATE = "False";
  };

  # secrets/env.age (names and where to get each: agenix-rules.nix); edit from the repo root: `agenix -e secrets/env.age`
  imports = [ agenix.homeManagerModules.default ];
  age.identityPaths = [ "${config.home.homeDirectory}/.config/age/key.txt" ];
  # decrypted at login into a temp dir; the stable paths below are symlinks to it
  age.secrets.env = {
    file = ../../secrets/env.age;
    path = "${config.home.homeDirectory}/.config/secrets/env";
  };
  # new machine: git-crypt unlock ~/.config/secrets/remembrall-git-crypt-key
  age.secrets.remembrall-git-crypt-key = {
    file = ../../secrets/remembrall-git-crypt-key.age;
    path = "${config.home.homeDirectory}/.config/secrets/remembrall-git-crypt-key";
  };
  # agenix from any directory: runs at the repo root (where agenix-rules.nix is) with the key preset
  home.packages = [
    (pkgs.writeShellScriptBin "agenix" ''
      cd ${config.home.homeDirectory}/.config/home-manager
      exec ${agenix.packages.${pkgs.stdenv.hostPlatform.system}.default}/bin/agenix -i ${config.home.homeDirectory}/.config/age/key.txt "$@"
    '')
  ];

  programs.zsh.initContent = ''
    [ -f "${env}" ] && . "${env}"
  '';
}
