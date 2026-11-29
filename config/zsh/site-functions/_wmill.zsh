#compdef wmill

# zsh completion support for wmill v1.876.0

autoload -U is-at-least

# shellcheck disable=SC2154
(( $+functions[__wmill_complete] )) ||
function __wmill_complete {
  local name="$1"; shift
  local action="$1"; shift
  integer ret=1
  local -a values
  local expl lines
  _tags "$name"
  while _tags; do
    if _requested "$name"; then
      # shellcheck disable=SC2034
      lines="$(wmill completions complete "${action}" "${@}")"
      values=("${(ps:\n:)lines}")
      if (( ${#values[@]} )); then
        while _next_label "$name" expl "$action"; do
          compadd -S '' "${expl[@]}" "${values[@]}"
        done
      fi
    fi
  done
}

# shellcheck disable=SC2154
_wmill() {
  local state

  function _commands() {
    local -a commands
    # shellcheck disable=SC2034
    commands=(
      'init:Bootstrap a windmill project with a wmill.yaml file'
      'refresh:Refresh wmill-managed project files (AGENTS.wmill.md, skills, tsconfig.wmill.json)'
      'app:app related commands'
      'flow:flow related commands'
      'script:script related commands'
      'workspace:workspace related commands'
      'resource:resource related commands'
      'resource-type:resource type related commands'
      'user:user related commands'
      'variable:variable related commands'
      'hub:Hub related commands. EXPERIMENTAL. INTERNAL USE ONLY.'
      'folder:folder related commands'
      'schedule:schedule related commands'
      'trigger:trigger related commands'
      'dev:Watch local file changes and live-reload the dev page for preview. Does NOT deploy to the remote workspace — use wmill sync push for that.'
      'sync:sync local with a remote workspaces or the opposite (push or pull)'
      'lint:Validate Windmill flow, schedule, and trigger YAML files in a directory (including AI agent tool names and flow groups/notes), and report script metadata that has no deployable content file'
      'digest:Compute the content digest of local scripts and flows, as the `digest` and `root_digest` claims of job OIDC tokens carry it. Run from the root of a sync checkout, pulled after the deployment'"'"'s dependency jobs completed: they write the lockfiles the digest covers. A flow also lists the digest of each inline step, as `<flow path>/<step id>`.'
      'review:Review a pull request on a git sync repository with the workspace'"'"'s AI, the way deployment requests are reviewed. Reads the changes and the base branch'"'"'s review instructions from git; the instance, workspace and token come from the flags, never from the checkout'"'"'s wmill.yaml.'
      'gitsync-settings:Manage git-sync settings between local wmill.yaml and Windmill backend'
      'protection-rules:Sync workspace protection rules between protection-rules.yaml and Windmill. The file is keyed by workspace name; keys must match wmill.yaml '"'"'workspaces'"'"'.'
      'instance:sync local with a remote instance or the opposite (push or pull)'
      'worker-groups:display worker groups, pull and push worker groups configs'
      'workers:List all workers grouped by worker groups'
      'queues:List all queues with their metrics'
      'dependencies:workspace dependencies related commands'
      'jobs:Manage jobs (import/export)'
      'job:Manage jobs (list, inspect, cancel)'
      'group:Manage workspace groups'
      'audit:View audit logs (requires admin)'
      'token:Manage API tokens'
      'trash:List, inspect and restore items deleted in the last three days (requires admin)'
      'generate-metadata:Regenerate stale local locks and script schemas and refresh wmill-lock.yaml content hashes (scripts, flows, apps). Writes local files only, not a deploy. Run it after edits that add or remove imports or change a script'"'"'s arguments, so the lock, the auto-generated UI schema, and wmill-lock.yaml stay in sync.'
      'docs:Search Windmill documentation.'
      'config:Show all available wmill.yaml configuration options'
      'datatable:datatable related commands'
      'pipeline:inspect asset-driven pipelines (scripts marked `// pipeline`, wired by `// on <spec>` annotations)'
      'ducklake:ducklake related commands'
      'object-storage:Object storage (S3) related commands. Operates on the workspace'"'"'s default object storage; use --storage to target a configured secondary storage.'
      'version:Show version information'
      'upgrade:Upgrade wmill executable to latest or given version.'
      'completions:Generate shell completions.'
    )
    _describe 'command' commands
  }

  function _command_args() {
    case "${words[1]}" in
      init) _wmill_init ;;
      refresh) _wmill_refresh ;;
      app) _wmill_app ;;
      flow) _wmill_flow ;;
      script) _wmill_script ;;
      workspace|profile) _wmill_workspace ;;
      resource) _wmill_resource ;;
      resource-type) _wmill_resource_type ;;
      user) _wmill_user ;;
      variable) _wmill_variable ;;
      hub) _wmill_hub ;;
      folder) _wmill_folder ;;
      schedule) _wmill_schedule ;;
      trigger) _wmill_trigger ;;
      dev) _wmill_dev ;;
      sync) _wmill_sync ;;
      lint) _wmill_lint ;;
      digest) _wmill_digest ;;
      review) _wmill_review ;;
      gitsync-settings) _wmill_gitsync_settings ;;
      protection-rules) _wmill_protection_rules ;;
      instance) _wmill_instance ;;
      worker-groups) _wmill_worker_groups ;;
      workers) _wmill_workers ;;
      queues) _wmill_queues ;;
      dependencies|deps) _wmill_dependencies ;;
      jobs) _wmill_jobs ;;
      job) _wmill_job ;;
      group) _wmill_group ;;
      audit) _wmill_audit ;;
      token) _wmill_token ;;
      trash) _wmill_trash ;;
      generate-metadata) _wmill_generate_metadata ;;
      docs) _wmill_docs ;;
      config) _wmill_config ;;
      datatable) _wmill_datatable ;;
      pipeline) _wmill_pipeline ;;
      ducklake) _wmill_ducklake ;;
      object-storage|s3) _wmill_object_storage ;;
      version|--version) _wmill_version ;;
      upgrade) _wmill_upgrade ;;
      completions) _wmill_completions ;;
    esac
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '1:command:_commands' \
    '*::sub command:->command_args'

  case "$state" in
    command_args) _command_args ;;
    workspace-string) __wmill_complete workspace string  ;;
    token-string) __wmill_complete token string  ;;
    baseUrl-string) __wmill_complete baseUrl string  ;;
    configDir-string) __wmill_complete configDir string  ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_init] )) || _wmill_init() {

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --use-default)'--use-default'[Use default settings without checking backend]' \
    '(-h --help --use-backend)'--use-backend'[Use backend git-sync settings if available]' \
    '(-h --help --repository)'--repository'[Specify repository path (e.g., u/user/repo) when using backend settings]:repo:->repo-string' \
    '(-h --help --bind-profile)'--bind-profile'[Automatically bind active workspace profile to current Git branch]' \
    '(-h --help --no-bind-profile)'--no-bind-profile'[Skip workspace profile binding prompt]'

  case "$state" in
    workspace-string) __wmill_complete workspace string init ;;
    token-string) __wmill_complete token string init ;;
    baseUrl-string) __wmill_complete baseUrl string init ;;
    configDir-string) __wmill_complete configDir string init ;;
    repo-string) __wmill_complete repo string init ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_refresh] )) || _wmill_refresh() {

  function _commands() {
    local -a commands
    # shellcheck disable=SC2034
    commands=(
      'prompts:Refresh AGENTS.wmill.md and managed skills. User-owned AGENTS.md and CLAUDE.md are never overwritten unless you opt in.'
      'tsconfig:Refresh the wmill-managed tsconfig.wmill.json (and Deno import map for Deno projects)'
    )
    _describe 'command' commands
  }

  function _command_args() {
    case "${words[1]}" in
      prompts) _wmill_refresh_prompts ;;
      tsconfig) _wmill_refresh_tsconfig ;;
    esac
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '1:command:_commands' \
    '*::sub command:->command_args'

  case "$state" in
    command_args) _command_args ;;
    workspace-string) __wmill_complete workspace string refresh ;;
    token-string) __wmill_complete token string refresh ;;
    baseUrl-string) __wmill_complete baseUrl string refresh ;;
    configDir-string) __wmill_complete configDir string refresh ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_refresh_prompts] )) || _wmill_refresh_prompts() {

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --yes)'--yes'[Non-interactive: append the @AGENTS.wmill.md include to an existing AGENTS.md / CLAUDE.md without prompting. Without it, a non-interactive run leaves an unlinked file untouched.]'

  case "$state" in
    workspace-string) __wmill_complete workspace string refresh prompts ;;
    token-string) __wmill_complete token string refresh prompts ;;
    baseUrl-string) __wmill_complete baseUrl string refresh prompts ;;
    configDir-string) __wmill_complete configDir string refresh prompts ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_refresh_tsconfig] )) || _wmill_refresh_tsconfig() {

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --yes)'--yes'[Non-interactive: wire an existing custom tsconfig.json/deno.json to the managed file without prompting (a previously-generated config is always migrated automatically).]'

  case "$state" in
    workspace-string) __wmill_complete workspace string refresh tsconfig ;;
    token-string) __wmill_complete token string refresh tsconfig ;;
    baseUrl-string) __wmill_complete baseUrl string refresh tsconfig ;;
    configDir-string) __wmill_complete configDir string refresh tsconfig ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_app] )) || _wmill_app() {

  function _commands() {
    local -a commands
    # shellcheck disable=SC2034
    commands=(
      'list:list all apps'
      'get:get an app'"'"'s details'
      'push:push a local app. With no args, infers the app from the current directory and the remote path from its location relative to wmill.yaml.'
      'dev:Start a development server for building apps with live reload and hot module replacement'
      'lint:Lint a raw app folder to validate structure and buildability'
      'bundle:Bundle a raw app folder to js/css without deploying it'
      'new:create a new raw app from a template'
      'generate-agents:regenerate AGENTS.md and DATATABLES.md from remote workspace'
      'generate-locks:DEPRECATED: re-generate app lockfiles. Use "wmill generate-metadata" instead.'
      'set-permissioned-as:Set the on_behalf_of_email for an app (requires admin or wm_deployers group)'
    )
    _describe 'command' commands
  }

  function _command_args() {
    case "${words[1]}" in
      list) _wmill_app_list ;;
      get) _wmill_app_get ;;
      push) _wmill_app_push ;;
      dev) _wmill_app_dev ;;
      lint) _wmill_app_lint ;;
      bundle) _wmill_app_bundle ;;
      new) _wmill_app_new ;;
      generate-agents) _wmill_app_generate_agents ;;
      generate-locks) _wmill_app_generate_locks ;;
      set-permissioned-as) _wmill_app_set_permissioned_as ;;
    esac
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --json)'--json'[Output as JSON (for piping to jq)]' \
    '1:command:_commands' \
    '*::sub command:->command_args'

  case "$state" in
    command_args) _command_args ;;
    workspace-string) __wmill_complete workspace string app ;;
    token-string) __wmill_complete token string app ;;
    baseUrl-string) __wmill_complete baseUrl string app ;;
    configDir-string) __wmill_complete configDir string app ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_app_list] )) || _wmill_app_list() {

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --json)'--json'[Output as JSON (for piping to jq)]'

  case "$state" in
    workspace-string) __wmill_complete workspace string app list ;;
    token-string) __wmill_complete token string app list ;;
    baseUrl-string) __wmill_complete baseUrl string app list ;;
    configDir-string) __wmill_complete configDir string app list ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_app_get] )) || _wmill_app_get() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --json)'--json'[Output as JSON (for piping to jq)]' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string app get ;;
    token-string) __wmill_complete token string app get ;;
    baseUrl-string) __wmill_complete baseUrl string app get ;;
    configDir-string) __wmill_complete configDir string app get ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_app_push] )) || _wmill_app_push() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '1:command:_commands'\
    '2::remote_path:->remote_path-string'

  case "$state" in
    workspace-string) __wmill_complete workspace string app push ;;
    token-string) __wmill_complete token string app push ;;
    baseUrl-string) __wmill_complete baseUrl string app push ;;
    configDir-string) __wmill_complete configDir string app push ;;
    remote_path-string) __wmill_complete remote_path string app push ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_app_dev] )) || _wmill_app_dev() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --port)'--port'[Port to run the dev server on (will find next available port if occupied)]:port:->port-number' \
    '(-h --help --host)'--host'[Host to bind the dev server to]:host:->host-string' \
    '(-h --help --entry)'--entry'[Entry point file (default: index.ts for Svelte, index.tsx otherwise)]:entry:->entry-string' \
    '(-h --help --no-open)'--no-open'[Don'"'"'t automatically open the browser]' \
    '(-h --help --recording)'--recording'[Frame the app in a shell with a Record button, to capture a replayable session recording of the app under development]' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string app dev ;;
    token-string) __wmill_complete token string app dev ;;
    baseUrl-string) __wmill_complete baseUrl string app dev ;;
    configDir-string) __wmill_complete configDir string app dev ;;
    port-number) __wmill_complete port number app dev ;;
    host-string) __wmill_complete host string app dev ;;
    entry-string) __wmill_complete entry string app dev ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_app_lint] )) || _wmill_app_lint() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --fix)'--fix'[Attempt to fix common issues (not implemented yet)]' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string app lint ;;
    token-string) __wmill_complete token string app lint ;;
    baseUrl-string) __wmill_complete baseUrl string app lint ;;
    configDir-string) __wmill_complete configDir string app lint ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_app_bundle] )) || _wmill_app_bundle() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --out)'--out'[Directory to write bundle.js and bundle.css into (default: <app_folder>/dist)]:dir:->dir-string' \
    '(-h --help --no-minify)'--no-minify'[Skip minification]' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string app bundle ;;
    token-string) __wmill_complete token string app bundle ;;
    baseUrl-string) __wmill_complete baseUrl string app bundle ;;
    configDir-string) __wmill_complete configDir string app bundle ;;
    dir-string) __wmill_complete dir string app bundle ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_app_new] )) || _wmill_app_new() {

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --summary)'--summary'[App summary (short description). Skips the prompt when provided. Triggers non-interactive mode.]:summary:->summary-string' \
    '(-h --help --path)'--path'[App path (e.g., f/folder/my_app or u/username/my_app). Skips the prompt when provided. Triggers non-interactive mode.]:path:->path-string' \
    '(-h --help --framework)'--framework'[Framework template: react19 | react18 | svelte5. Skips the prompt when provided. Triggers non-interactive mode.]:framework:->framework-string' \
    '(-h --help --datatable)'--datatable'[Datatable to wire up. Without this flag in non-interactive mode, no datatable is configured.]:datatable:->datatable-string' \
    '(-h --help --schema)'--schema'[Schema to use with --datatable. If it doesn'"'"'t exist yet, a sql_to_apply/ migration (CREATE SCHEMA IF NOT EXISTS) is written for it.]:schema:->schema-string' \
    '(-h --help --overwrite)'--overwrite'[Overwrite the target directory if it already exists, without prompting.]' \
    '(-h --help --no-open-in-desktop)'--no-open-in-desktop'[Do not prompt to open the new app in Claude Desktop.]'

  case "$state" in
    workspace-string) __wmill_complete workspace string app new ;;
    token-string) __wmill_complete token string app new ;;
    baseUrl-string) __wmill_complete baseUrl string app new ;;
    configDir-string) __wmill_complete configDir string app new ;;
    summary-string) __wmill_complete summary string app new ;;
    path-string) __wmill_complete path string app new ;;
    framework-string) __wmill_complete framework string app new ;;
    datatable-string) __wmill_complete datatable string app new ;;
    schema-string) __wmill_complete schema string app new ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_app_generate_agents] )) || _wmill_app_generate_agents() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string app generate-agents ;;
    token-string) __wmill_complete token string app generate-agents ;;
    baseUrl-string) __wmill_complete baseUrl string app generate-agents ;;
    configDir-string) __wmill_complete configDir string app generate-agents ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_app_generate_locks] )) || _wmill_app_generate_locks() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --yes)'--yes'[Skip confirmation prompt]' \
    '(-h --help --dry-run)'--dry-run'[Perform a dry run without making changes]' \
    '(-h --help --default-ts)'--default-ts'[Default TypeScript runtime (bun or deno)]:runtime:->runtime-string' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string app generate-locks ;;
    token-string) __wmill_complete token string app generate-locks ;;
    baseUrl-string) __wmill_complete baseUrl string app generate-locks ;;
    configDir-string) __wmill_complete configDir string app generate-locks ;;
    runtime-string) __wmill_complete runtime string app generate-locks ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_app_set_permissioned_as] )) || _wmill_app_set_permissioned_as() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '1:command:_commands'\
    '2:email:->email-string'

  case "$state" in
    workspace-string) __wmill_complete workspace string app set-permissioned-as ;;
    token-string) __wmill_complete token string app set-permissioned-as ;;
    baseUrl-string) __wmill_complete baseUrl string app set-permissioned-as ;;
    configDir-string) __wmill_complete configDir string app set-permissioned-as ;;
    email-string) __wmill_complete email string app set-permissioned-as ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_flow] )) || _wmill_flow() {

  function _commands() {
    local -a commands
    # shellcheck disable=SC2034
    commands=(
      'list:list all flows'
      'get:get a flow'"'"'s details'
      'push:push a local flow spec. This overrides any remote versions.'
      'run:run a flow by path.'
      'preview:preview a local flow without deploying it. <flow_path> is the flow'"'"'s Windmill path (f/x/my_flow), its .flow/__flow folder or its flow.yaml. Runs the flow definition from local files and uses local PathScripts by default. Pass --step <id> to run only one module in isolation (resolves nested steps inside branchone/branchall/forloopflow/whileloopflow plus the special preprocessor/failure modules; supported step types: rawscript, script, flow).'
      'generate-locks:DEPRECATED: re-generate flow lock files. Use "wmill generate-metadata" instead.'
      'new:create a new empty flow'
      'bootstrap:create a new empty flow (alias for new)'
      'history:Show version history for a flow'
      'show-version:Show a specific version of a flow'
      'set-permissioned-as:Set the on_behalf_of_email for a flow (requires admin or wm_deployers group)'
    )
    _describe 'command' commands
  }

  function _command_args() {
    case "${words[1]}" in
      list) _wmill_flow_list ;;
      get) _wmill_flow_get ;;
      push) _wmill_flow_push ;;
      run) _wmill_flow_run ;;
      preview) _wmill_flow_preview ;;
      generate-locks) _wmill_flow_generate_locks ;;
      new) _wmill_flow_new ;;
      bootstrap) _wmill_flow_bootstrap ;;
      history) _wmill_flow_history ;;
      show-version) _wmill_flow_show_version ;;
      set-permissioned-as) _wmill_flow_set_permissioned_as ;;
    esac
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --show-archived)'--show-archived'[Enable archived flows in output]' \
    '(-h --help --json)'--json'[Output as JSON (for piping to jq)]' \
    '1:command:_commands' \
    '*::sub command:->command_args'

  case "$state" in
    command_args) _command_args ;;
    workspace-string) __wmill_complete workspace string flow ;;
    token-string) __wmill_complete token string flow ;;
    baseUrl-string) __wmill_complete baseUrl string flow ;;
    configDir-string) __wmill_complete configDir string flow ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_flow_list] )) || _wmill_flow_list() {

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --show-archived)'--show-archived'[Enable archived flows in output]' \
    '(-h --help --json)'--json'[Output as JSON (for piping to jq)]'

  case "$state" in
    workspace-string) __wmill_complete workspace string flow list ;;
    token-string) __wmill_complete token string flow list ;;
    baseUrl-string) __wmill_complete baseUrl string flow list ;;
    configDir-string) __wmill_complete configDir string flow list ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_flow_get] )) || _wmill_flow_get() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --json)'--json'[Output as JSON (for piping to jq)]' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string flow get ;;
    token-string) __wmill_complete token string flow get ;;
    baseUrl-string) __wmill_complete baseUrl string flow get ;;
    configDir-string) __wmill_complete configDir string flow get ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_flow_push] )) || _wmill_flow_push() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --message)'--message'[Deployment message]:message:->message-string' \
    '1:command:_commands'\
    '2:remote_path:->remote_path-string'

  case "$state" in
    workspace-string) __wmill_complete workspace string flow push ;;
    token-string) __wmill_complete token string flow push ;;
    baseUrl-string) __wmill_complete baseUrl string flow push ;;
    configDir-string) __wmill_complete configDir string flow push ;;
    message-string) __wmill_complete message string flow push ;;
    remote_path-string) __wmill_complete remote_path string flow push ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_flow_run] )) || _wmill_flow_run() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help -d --data)'{-d,--data}'[Inputs specified as a JSON string or a file using @<filename> or stdin using @-. A resource argument is the bare string $res:<path> as its whole value, and a variable argument is the bare string $var:<path> — not an object wrapper keyed on $res/$var, and not a plain path.]:data:->data-string' \
    '(-h --help -s --silent)'{-s,--silent}'[Do not ouput anything other then the final output. Useful for scripting.]' \
    '(-h --help --tag)'--tag'[Override the worker tag the run is dispatched to (e.g. to route it to dev workers instead of the flow'"'"'s default tag).]:tag:->tag-string' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string flow run ;;
    token-string) __wmill_complete token string flow run ;;
    baseUrl-string) __wmill_complete baseUrl string flow run ;;
    configDir-string) __wmill_complete configDir string flow run ;;
    data-string) __wmill_complete data string flow run ;;
    tag-string) __wmill_complete tag string flow run ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_flow_preview] )) || _wmill_flow_preview() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help -d --data)'{-d,--data}'[Inputs specified as a JSON string or a file using @<filename> or stdin using @-. A resource argument is the bare string $res:<path> as its whole value, and a variable argument is the bare string $var:<path> — not an object wrapper keyed on $res/$var, and not a plain path.]:data:->data-string' \
    '(-h --help -s --silent)'{-s,--silent}'[Do not output anything other then the final output. Useful for scripting.]' \
    '(-h --help --remote)'--remote'[Use deployed workspace scripts for PathScript steps instead of local files.]' \
    '(-h --help --step)'--step'[Run only the named step instead of the whole flow. Honors --data as the step'"'"'s args and --remote / local-PathScript resolution the same way the full-flow preview does.]:step_id:->step_id-string' \
    '(-h --help --tag)'--tag'[Override the worker tag the preview is dispatched to (e.g. to route it to dev workers instead of the flow'"'"'s default tag).]:tag:->tag-string' \
    '(-h --help --on-behalf-of)'--on-behalf-of'[Run the preview as this user or group (an email, u/<username> or g/<group>) instead of yourself, e.g. to reproduce a run_on_behalf_of identity. Requires being an admin or a member of wm_deployers.]:identity:->identity-string' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string flow preview ;;
    token-string) __wmill_complete token string flow preview ;;
    baseUrl-string) __wmill_complete baseUrl string flow preview ;;
    configDir-string) __wmill_complete configDir string flow preview ;;
    data-string) __wmill_complete data string flow preview ;;
    step_id-string) __wmill_complete step_id string flow preview ;;
    tag-string) __wmill_complete tag string flow preview ;;
    identity-string) __wmill_complete identity string flow preview ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_flow_generate_locks] )) || _wmill_flow_generate_locks() {

  function _commands() {
    _files
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --yes)'--yes'[Skip confirmation prompt]' \
    '(-h --help --dry-run)'--dry-run'[Perform a dry run without making changes]' \
    '(-h --help -i --includes)'{-i,--includes}'[Comma separated patterns to specify which file to take into account (among files that are compatible with windmill). Patterns can include * (any string until '"'"'/'"'"') and ** (any string)]:patterns:_files' \
    '(-h --help -e --excludes)'{-e,--excludes}'[Comma separated patterns to specify which file to NOT take into account.]:patterns:_files' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string flow generate-locks ;;
    token-string) __wmill_complete token string flow generate-locks ;;
    baseUrl-string) __wmill_complete baseUrl string flow generate-locks ;;
    configDir-string) __wmill_complete configDir string flow generate-locks ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_flow_new] )) || _wmill_flow_new() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --summary)'--summary'[flow summary]:summary:->summary-string' \
    '(-h --help --description)'--description'[flow description]:description:->description-string' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string flow new ;;
    token-string) __wmill_complete token string flow new ;;
    baseUrl-string) __wmill_complete baseUrl string flow new ;;
    configDir-string) __wmill_complete configDir string flow new ;;
    summary-string) __wmill_complete summary string flow new ;;
    description-string) __wmill_complete description string flow new ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_flow_bootstrap] )) || _wmill_flow_bootstrap() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --summary)'--summary'[flow summary]:summary:->summary-string' \
    '(-h --help --description)'--description'[flow description]:description:->description-string' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string flow bootstrap ;;
    token-string) __wmill_complete token string flow bootstrap ;;
    baseUrl-string) __wmill_complete baseUrl string flow bootstrap ;;
    configDir-string) __wmill_complete configDir string flow bootstrap ;;
    summary-string) __wmill_complete summary string flow bootstrap ;;
    description-string) __wmill_complete description string flow bootstrap ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_flow_history] )) || _wmill_flow_history() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --json)'--json'[Output as JSON (for piping to jq)]' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string flow history ;;
    token-string) __wmill_complete token string flow history ;;
    baseUrl-string) __wmill_complete baseUrl string flow history ;;
    configDir-string) __wmill_complete configDir string flow history ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_flow_show_version] )) || _wmill_flow_show_version() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --json)'--json'[Output as JSON (for piping to jq)]' \
    '1:command:_commands'\
    '2:version:->version-string'

  case "$state" in
    workspace-string) __wmill_complete workspace string flow show-version ;;
    token-string) __wmill_complete token string flow show-version ;;
    baseUrl-string) __wmill_complete baseUrl string flow show-version ;;
    configDir-string) __wmill_complete configDir string flow show-version ;;
    version-string) __wmill_complete version string flow show-version ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_flow_set_permissioned_as] )) || _wmill_flow_set_permissioned_as() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '1:command:_commands'\
    '2:email:->email-string'

  case "$state" in
    workspace-string) __wmill_complete workspace string flow set-permissioned-as ;;
    token-string) __wmill_complete token string flow set-permissioned-as ;;
    baseUrl-string) __wmill_complete baseUrl string flow set-permissioned-as ;;
    configDir-string) __wmill_complete configDir string flow set-permissioned-as ;;
    email-string) __wmill_complete email string flow set-permissioned-as ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_script] )) || _wmill_script() {

  function _commands() {
    local -a commands
    # shellcheck disable=SC2034
    commands=(
      'list:list all scripts'
      'push:push a local script spec. This overrides any remote versions. Use the script file (.ts, .js, .py, .sh)'
      'get:get a script'"'"'s details'
      'show:show a script'"'"'s content (alias for get)'
      'run:run a script by path'
      'preview:preview a local script without deploying it. Supports both regular and codebase scripts.'
      'new:create a new script'
      'bootstrap:create a new script (alias for new)'
      'generate-metadata:DEPRECATED: re-generate script metadata. Use top-level "wmill generate-metadata" instead.'
      'set-permissioned-as:Set the on_behalf_of_email for a script (requires admin or wm_deployers group)'
      'history:show version history for a script'
    )
    _describe 'command' commands
  }

  function _command_args() {
    case "${words[1]}" in
      list) _wmill_script_list ;;
      push) _wmill_script_push ;;
      get) _wmill_script_get ;;
      show) _wmill_script_show ;;
      run) _wmill_script_run ;;
      preview) _wmill_script_preview ;;
      new) _wmill_script_new ;;
      bootstrap) _wmill_script_bootstrap ;;
      generate-metadata) _wmill_script_generate_metadata ;;
      set-permissioned-as) _wmill_script_set_permissioned_as ;;
      history) _wmill_script_history ;;
    esac
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --show-archived)'--show-archived'[Show archived scripts instead of active ones]' \
    '(-h --help --json)'--json'[Output as JSON (for piping to jq)]' \
    '1:command:_commands' \
    '*::sub command:->command_args'

  case "$state" in
    command_args) _command_args ;;
    workspace-string) __wmill_complete workspace string script ;;
    token-string) __wmill_complete token string script ;;
    baseUrl-string) __wmill_complete baseUrl string script ;;
    configDir-string) __wmill_complete configDir string script ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_script_list] )) || _wmill_script_list() {

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --show-archived)'--show-archived'[Show archived scripts instead of active ones]' \
    '(-h --help --json)'--json'[Output as JSON (for piping to jq)]'

  case "$state" in
    workspace-string) __wmill_complete workspace string script list ;;
    token-string) __wmill_complete token string script list ;;
    baseUrl-string) __wmill_complete baseUrl string script list ;;
    configDir-string) __wmill_complete configDir string script list ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_script_push] )) || _wmill_script_push() {

  function _commands() {
    _files
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --message)'--message'[Deployment message]:message:->message-string' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string script push ;;
    token-string) __wmill_complete token string script push ;;
    baseUrl-string) __wmill_complete baseUrl string script push ;;
    configDir-string) __wmill_complete configDir string script push ;;
    message-string) __wmill_complete message string script push ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_script_get] )) || _wmill_script_get() {

  function _commands() {
    _files
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --json)'--json'[Output as JSON (for piping to jq)]' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string script get ;;
    token-string) __wmill_complete token string script get ;;
    baseUrl-string) __wmill_complete baseUrl string script get ;;
    configDir-string) __wmill_complete configDir string script get ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_script_show] )) || _wmill_script_show() {

  function _commands() {
    _files
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string script show ;;
    token-string) __wmill_complete token string script show ;;
    baseUrl-string) __wmill_complete baseUrl string script show ;;
    configDir-string) __wmill_complete configDir string script show ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_script_run] )) || _wmill_script_run() {

  function _commands() {
    _files
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help -d --data)'{-d,--data}'[Inputs specified as a JSON string or a file using @<filename> or stdin using @-. A resource argument is the bare string $res:<path> as its whole value, and a variable argument is the bare string $var:<path> — not an object wrapper keyed on $res/$var, and not a plain path.]:data:_files' \
    '(-h --help -s --silent)'{-s,--silent}'[Do not output anything other then the final output. Useful for scripting.]' \
    '(-h --help --tag)'--tag'[Override the worker tag the run is dispatched to (e.g. to route it to dev workers instead of the script'"'"'s default tag).]:tag:->tag-string' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string script run ;;
    token-string) __wmill_complete token string script run ;;
    baseUrl-string) __wmill_complete baseUrl string script run ;;
    configDir-string) __wmill_complete configDir string script run ;;
    tag-string) __wmill_complete tag string script run ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_script_preview] )) || _wmill_script_preview() {

  function _commands() {
    _files
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help -d --data)'{-d,--data}'[Inputs specified as a JSON string or a file using @<filename> or stdin using @-. A resource argument is the bare string $res:<path> as its whole value, and a variable argument is the bare string $var:<path> — not an object wrapper keyed on $res/$var, and not a plain path.]:data:_files' \
    '(-h --help -s --silent)'{-s,--silent}'[Do not output anything other than the final output. Useful for scripting.]' \
    '(-h --help --tag)'--tag'[Override the worker tag the preview is dispatched to (e.g. to route it to dev workers instead of the script'"'"'s default tag).]:tag:->tag-string' \
    '(-h --help --on-behalf-of)'--on-behalf-of'[Run the preview as this user or group (an email, u/<username> or g/<group>) instead of yourself, e.g. to reproduce a run_on_behalf_of identity. Requires being an admin or a member of wm_deployers.]:identity:->identity-string' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string script preview ;;
    token-string) __wmill_complete token string script preview ;;
    baseUrl-string) __wmill_complete baseUrl string script preview ;;
    configDir-string) __wmill_complete configDir string script preview ;;
    tag-string) __wmill_complete tag string script preview ;;
    identity-string) __wmill_complete identity string script preview ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_script_new] )) || _wmill_script_new() {

  function _commands() {
    _files
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --summary)'--summary'[script summary]:summary:->summary-string' \
    '(-h --help --description)'--description'[script description]:description:->description-string' \
    '1:command:_commands'\
    '2:language:->language-string'

  case "$state" in
    workspace-string) __wmill_complete workspace string script new ;;
    token-string) __wmill_complete token string script new ;;
    baseUrl-string) __wmill_complete baseUrl string script new ;;
    configDir-string) __wmill_complete configDir string script new ;;
    summary-string) __wmill_complete summary string script new ;;
    description-string) __wmill_complete description string script new ;;
    language-string) __wmill_complete language string script new ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_script_bootstrap] )) || _wmill_script_bootstrap() {

  function _commands() {
    _files
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --summary)'--summary'[script summary]:summary:->summary-string' \
    '(-h --help --description)'--description'[script description]:description:->description-string' \
    '1:command:_commands'\
    '2:language:->language-string'

  case "$state" in
    workspace-string) __wmill_complete workspace string script bootstrap ;;
    token-string) __wmill_complete token string script bootstrap ;;
    baseUrl-string) __wmill_complete baseUrl string script bootstrap ;;
    configDir-string) __wmill_complete configDir string script bootstrap ;;
    summary-string) __wmill_complete summary string script bootstrap ;;
    description-string) __wmill_complete description string script bootstrap ;;
    language-string) __wmill_complete language string script bootstrap ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_script_generate_metadata] )) || _wmill_script_generate_metadata() {

  function _commands() {
    _files
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --yes)'--yes'[Skip confirmation prompt]' \
    '(-h --help --dry-run)'--dry-run'[Perform a dry run without making changes]' \
    '(-h --help --lock-only)'--lock-only'[re-generate only the lock]' \
    '(-h --help --schema-only)'--schema-only'[re-generate only script schema]' \
    '(-h --help -i --includes)'{-i,--includes}'[Comma separated patterns to specify which file to take into account (among files that are compatible with windmill). Patterns can include * (any string until '"'"'/'"'"') and ** (any string)]:patterns:_files' \
    '(-h --help -e --excludes)'{-e,--excludes}'[Comma separated patterns to specify which file to NOT take into account.]:patterns:_files' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string script generate-metadata ;;
    token-string) __wmill_complete token string script generate-metadata ;;
    baseUrl-string) __wmill_complete baseUrl string script generate-metadata ;;
    configDir-string) __wmill_complete configDir string script generate-metadata ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_script_set_permissioned_as] )) || _wmill_script_set_permissioned_as() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '1:command:_commands'\
    '2:email:->email-string'

  case "$state" in
    workspace-string) __wmill_complete workspace string script set-permissioned-as ;;
    token-string) __wmill_complete token string script set-permissioned-as ;;
    baseUrl-string) __wmill_complete baseUrl string script set-permissioned-as ;;
    configDir-string) __wmill_complete configDir string script set-permissioned-as ;;
    email-string) __wmill_complete email string script set-permissioned-as ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_script_history] )) || _wmill_script_history() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --json)'--json'[Output as JSON (for piping to jq)]' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string script history ;;
    token-string) __wmill_complete token string script history ;;
    baseUrl-string) __wmill_complete baseUrl string script history ;;
    configDir-string) __wmill_complete configDir string script history ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_workspace] )) || _wmill_workspace() {

  function _commands() {
    local -a commands
    # shellcheck disable=SC2034
    commands=(
      'switch:Switch to another workspace'
      'add:Add a workspace'
      'remove:Remove a workspace'
      'whoami:Show the currently active user'
      'list:List local workspace profiles'
      'list-remote:List workspaces on the remote server that you have access to'
      'list-forks:List forked workspaces on the remote server'
      'bind:Create or update a workspace entry in wmill.yaml from the active profile'
      'unbind:Remove baseUrl and workspaceId from a workspace entry'
      'fork:Create a forked workspace from its parent workspace.'
      'delete-fork:Delete a forked workspace'
      'merge:Compare and deploy changes between a fork and its parent workspace'
      'connect-slack:Non-interactively connect Slack to the active workspace using a pre-minted bot token (xoxb-...). Produces the same artifacts as the UI OAuth flow: workspace_settings fields, g/slack group, f/slack_bot folder, and the encrypted bot token variable + resource at f/slack_bot/bot_token.'
      'disconnect-slack:Clear slack_team_id / slack_name on the active workspace (marks the workspace as disconnected). Does NOT remove the bot token variable/resource/folder/group — delete those from the local sync folder and run '"'"'wmill sync push'"'"' to tear them down. Does NOT remove the workspace-level OAuth override — set slack_oauth_client_id/_secret to '"'"''"'"' in settings.yaml and push.'
      'get-settings:Print the active workspace'"'"'s settings in the layout of the settings.yaml that '"'"'wmill sync'"'"' writes. Secrets show as __SENSITIVE_AND_UNCHANGED__ unless --encrypted. Admin only.'
      'apply-settings:Apply a settings document (YAML or JSON, in the layout of settings.yaml) to the active workspace. Only the settings the file states are changed, unless --replace; a setting set to null is cleared. A secret left as __SENSITIVE_AND_UNCHANGED__ keeps its value. Shows the changes and asks before applying. Admin only.'
    )
    _describe 'command' commands
  }

  function _command_args() {
    case "${words[1]}" in
      switch) _wmill_workspace_switch ;;
      add) _wmill_workspace_add ;;
      remove) _wmill_workspace_remove ;;
      whoami) _wmill_workspace_whoami ;;
      list) _wmill_workspace_list ;;
      list-remote) _wmill_workspace_list_remote ;;
      list-forks) _wmill_workspace_list_forks ;;
      bind) _wmill_workspace_bind ;;
      unbind) _wmill_workspace_unbind ;;
      fork) _wmill_workspace_fork ;;
      delete-fork) _wmill_workspace_delete_fork ;;
      merge) _wmill_workspace_merge ;;
      connect-slack) _wmill_workspace_connect_slack ;;
      disconnect-slack) _wmill_workspace_disconnect_slack ;;
      get-settings) _wmill_workspace_get_settings ;;
      apply-settings) _wmill_workspace_apply_settings ;;
    esac
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '1:command:_commands' \
    '*::sub command:->command_args'

  case "$state" in
    command_args) _command_args ;;
    workspace-string) __wmill_complete workspace string workspace ;;
    token-string) __wmill_complete token string workspace ;;
    baseUrl-string) __wmill_complete baseUrl string workspace ;;
    configDir-string) __wmill_complete configDir string workspace ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_workspace_switch] )) || _wmill_workspace_switch() {

  function _commands() {
    __wmill_complete workspace_name workspace workspace switch
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string workspace switch ;;
    token-string) __wmill_complete token string workspace switch ;;
    baseUrl-string) __wmill_complete baseUrl string workspace switch ;;
    configDir-string) __wmill_complete configDir string workspace switch ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_workspace_add] )) || _wmill_workspace_add() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help -c --create)'{-c,--create}'[Create the workspace if it does not exist]' \
    '(-h --help --create-workspace-name)'--create-workspace-name'[Specify the workspace name. Ignored if --create is not specified or the workspace already exists. Will default to the workspace id.]:workspace_name:->workspace_name-string' \
    '(-h --help --create-username)'--create-username'[Specify your own username in the newly created workspace. Ignored if --create is not specified, the workspace already exists or automatic username creation is enabled on the instance.]:username:->username-string' \
    '1:command:_commands'\
    '2::workspace_id:->workspace_id-string'\
    '3::remote:->remote-string'

  case "$state" in
    workspace-string) __wmill_complete workspace string workspace add ;;
    token-string) __wmill_complete token string workspace add ;;
    baseUrl-string) __wmill_complete baseUrl string workspace add ;;
    configDir-string) __wmill_complete configDir string workspace add ;;
    workspace_name-string) __wmill_complete workspace_name string workspace add ;;
    username-string) __wmill_complete username string workspace add ;;
    workspace_id-string) __wmill_complete workspace_id string workspace add ;;
    remote-string) __wmill_complete remote string workspace add ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_workspace_remove] )) || _wmill_workspace_remove() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string workspace remove ;;
    token-string) __wmill_complete token string workspace remove ;;
    baseUrl-string) __wmill_complete baseUrl string workspace remove ;;
    configDir-string) __wmill_complete configDir string workspace remove ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_workspace_whoami] )) || _wmill_workspace_whoami() {

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string'

  case "$state" in
    workspace-string) __wmill_complete workspace string workspace whoami ;;
    token-string) __wmill_complete token string workspace whoami ;;
    baseUrl-string) __wmill_complete baseUrl string workspace whoami ;;
    configDir-string) __wmill_complete configDir string workspace whoami ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_workspace_list] )) || _wmill_workspace_list() {

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string'

  case "$state" in
    workspace-string) __wmill_complete workspace string workspace list ;;
    token-string) __wmill_complete token string workspace list ;;
    baseUrl-string) __wmill_complete baseUrl string workspace list ;;
    configDir-string) __wmill_complete configDir string workspace list ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_workspace_list_remote] )) || _wmill_workspace_list_remote() {

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --as-superadmin)'--as-superadmin'[List ALL workspaces on the instance (requires the token to belong to a superadmin/devops user)]'

  case "$state" in
    workspace-string) __wmill_complete workspace string workspace list-remote ;;
    token-string) __wmill_complete token string workspace list-remote ;;
    baseUrl-string) __wmill_complete baseUrl string workspace list-remote ;;
    configDir-string) __wmill_complete configDir string workspace list-remote ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_workspace_list_forks] )) || _wmill_workspace_list_forks() {

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string'

  case "$state" in
    workspace-string) __wmill_complete workspace string workspace list-forks ;;
    token-string) __wmill_complete token string workspace list-forks ;;
    baseUrl-string) __wmill_complete baseUrl string workspace list-forks ;;
    configDir-string) __wmill_complete configDir string workspace list-forks ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_workspace_bind] )) || _wmill_workspace_bind() {

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --workspace)'--workspace'[Workspace name (default: current branch or workspaceId)]:name:->name-string' \
    '(-h --help --branch)'--branch'[Git branch to associate (default: workspace name)]:branch:->branch-string'

  case "$state" in
    token-string) __wmill_complete token string workspace bind ;;
    baseUrl-string) __wmill_complete baseUrl string workspace bind ;;
    configDir-string) __wmill_complete configDir string workspace bind ;;
    name-string) __wmill_complete name string workspace bind ;;
    branch-string) __wmill_complete branch string workspace bind ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_workspace_unbind] )) || _wmill_workspace_unbind() {

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --workspace)'--workspace'[Workspace to unbind]:name:->name-string'

  case "$state" in
    token-string) __wmill_complete token string workspace unbind ;;
    baseUrl-string) __wmill_complete baseUrl string workspace unbind ;;
    configDir-string) __wmill_complete configDir string workspace unbind ;;
    name-string) __wmill_complete name string workspace unbind ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_workspace_fork] )) || _wmill_workspace_fork() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --create-workspace-name)'--create-workspace-name'[Specify the workspace name. Ignored if --create is not specified or the workspace already exists. Will default to the workspace id.]:workspace_name:->workspace_name-string' \
    '(-h --help --color)'--color'[Workspace color (hex code, e.g. #ff0000)]:color:->color-string' \
    '(-h --help --datatable-behavior)'--datatable-behavior'[How to handle datatables: skip, schema_only, or schema_and_data (default: interactive prompt)]:behavior:->behavior-string' \
    '(-h --help --from-branch)'--from-branch'[Non-interactive override for the '"'"'turn my current working branch into the fork'"'"' workflow: base the fork on <branch> (its bound workspace is the parent) and rename the current branch onto wm-fork/<branch>/<id>. Usually unneeded — from a working branch `wmill workspace fork` offers this interactively; from a base branch it creates a fresh fork branch.]:branch:->branch-string' \
    '(-h --help -y --yes)'{-y,--yes}'[Skip interactive prompts (defaults datatable behavior to '"'"'skip'"'"'). On a non-base branch, requires --from-branch since the base branch can'"'"'t be prompted for.]' \
    '1:command:_commands'\
    '2::workspace_id:->workspace_id-string'

  case "$state" in
    workspace-string) __wmill_complete workspace string workspace fork ;;
    token-string) __wmill_complete token string workspace fork ;;
    baseUrl-string) __wmill_complete baseUrl string workspace fork ;;
    configDir-string) __wmill_complete configDir string workspace fork ;;
    workspace_name-string) __wmill_complete workspace_name string workspace fork ;;
    color-string) __wmill_complete color string workspace fork ;;
    behavior-string) __wmill_complete behavior string workspace fork ;;
    branch-string) __wmill_complete branch string workspace fork ;;
    workspace_id-string) __wmill_complete workspace_id string workspace fork ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_workspace_delete_fork] )) || _wmill_workspace_delete_fork() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help -y --yes)'{-y,--yes}'[Skip confirmation prompt]' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string workspace delete-fork ;;
    token-string) __wmill_complete token string workspace delete-fork ;;
    baseUrl-string) __wmill_complete baseUrl string workspace delete-fork ;;
    configDir-string) __wmill_complete configDir string workspace delete-fork ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_workspace_merge] )) || _wmill_workspace_merge() {

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --direction)'--direction'[Deploy direction: to-parent or to-fork]:direction:->direction-string' \
    '(-h --help --all)'--all'[Deploy all changed items including conflicts]' \
    '(-h --help --skip-conflicts)'--skip-conflicts'[Skip items modified in both workspaces]' \
    '(-h --help --include)'--include'[Comma-separated kind:path items to include (e.g. script:f/test/main,flow:f/my/flow)]:items:->items-string' \
    '(-h --help --exclude)'--exclude'[Comma-separated kind:path items to exclude]:items:->items-string' \
    '(-h --help --preserve-on-behalf-of)'--preserve-on-behalf-of'[Preserve original on_behalf_of/permissioned_as values]' \
    '(-h --help -y --yes)'{-y,--yes}'[Non-interactive mode (deploy without prompts)]'

  case "$state" in
    workspace-string) __wmill_complete workspace string workspace merge ;;
    token-string) __wmill_complete token string workspace merge ;;
    baseUrl-string) __wmill_complete baseUrl string workspace merge ;;
    configDir-string) __wmill_complete configDir string workspace merge ;;
    direction-string) __wmill_complete direction string workspace merge ;;
    items-string) __wmill_complete items string workspace merge ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_workspace_connect_slack] )) || _wmill_workspace_connect_slack() {

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --bot-token)'--bot-token'[Slack bot token (xoxb-...)]:bot_token:->bot_token-string' \
    '(-h --help --team-id)'--team-id'[Slack team id]:team_id:->team_id-string' \
    '(-h --help --team-name)'--team-name'[Slack team name]:team_name:->team_name-string'

  case "$state" in
    workspace-string) __wmill_complete workspace string workspace connect-slack ;;
    token-string) __wmill_complete token string workspace connect-slack ;;
    baseUrl-string) __wmill_complete baseUrl string workspace connect-slack ;;
    configDir-string) __wmill_complete configDir string workspace connect-slack ;;
    bot_token-string) __wmill_complete bot_token string workspace connect-slack ;;
    team_id-string) __wmill_complete team_id string workspace connect-slack ;;
    team_name-string) __wmill_complete team_name string workspace connect-slack ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_workspace_disconnect_slack] )) || _wmill_workspace_disconnect_slack() {

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string'

  case "$state" in
    workspace-string) __wmill_complete workspace string workspace disconnect-slack ;;
    token-string) __wmill_complete token string workspace disconnect-slack ;;
    baseUrl-string) __wmill_complete baseUrl string workspace disconnect-slack ;;
    configDir-string) __wmill_complete configDir string workspace disconnect-slack ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_workspace_get_settings] )) || _wmill_workspace_get_settings() {

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --encrypted)'--encrypted'[Write secrets encrypted with the workspace key, as '"'"'wmill sync pull'"'"' does]' \
    '(-h --help --json)'--json'[Output as JSON]'

  case "$state" in
    workspace-string) __wmill_complete workspace string workspace get-settings ;;
    token-string) __wmill_complete token string workspace get-settings ;;
    baseUrl-string) __wmill_complete baseUrl string workspace get-settings ;;
    configDir-string) __wmill_complete configDir string workspace get-settings ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_workspace_apply_settings] )) || _wmill_workspace_apply_settings() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --dry-run)'--dry-run'[Only show the changes]' \
    '(-h --help --replace)'--replace'[Also clear the settings the file omits, as '"'"'wmill sync push'"'"' does]' \
    '(-h --help -y --yes)'{-y,--yes}'[Apply without asking]' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string workspace apply-settings ;;
    token-string) __wmill_complete token string workspace apply-settings ;;
    baseUrl-string) __wmill_complete baseUrl string workspace apply-settings ;;
    configDir-string) __wmill_complete configDir string workspace apply-settings ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_resource] )) || _wmill_resource() {

  function _commands() {
    local -a commands
    # shellcheck disable=SC2034
    commands=(
      'list:list all resources'
      'get:get a resource'"'"'s details'
      'new:create a new resource locally'
      'push:push a local resource spec. This overrides any remote versions.'
    )
    _describe 'command' commands
  }

  function _command_args() {
    case "${words[1]}" in
      list) _wmill_resource_list ;;
      get) _wmill_resource_get ;;
      new) _wmill_resource_new ;;
      push) _wmill_resource_push ;;
    esac
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --json)'--json'[Output as JSON (for piping to jq)]' \
    '1:command:_commands' \
    '*::sub command:->command_args'

  case "$state" in
    command_args) _command_args ;;
    workspace-string) __wmill_complete workspace string resource ;;
    token-string) __wmill_complete token string resource ;;
    baseUrl-string) __wmill_complete baseUrl string resource ;;
    configDir-string) __wmill_complete configDir string resource ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_resource_list] )) || _wmill_resource_list() {

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --json)'--json'[Output as JSON (for piping to jq)]'

  case "$state" in
    workspace-string) __wmill_complete workspace string resource list ;;
    token-string) __wmill_complete token string resource list ;;
    baseUrl-string) __wmill_complete baseUrl string resource list ;;
    configDir-string) __wmill_complete configDir string resource list ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_resource_get] )) || _wmill_resource_get() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --json)'--json'[Output as JSON (for piping to jq)]' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string resource get ;;
    token-string) __wmill_complete token string resource get ;;
    baseUrl-string) __wmill_complete baseUrl string resource get ;;
    configDir-string) __wmill_complete configDir string resource get ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_resource_new] )) || _wmill_resource_new() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string resource new ;;
    token-string) __wmill_complete token string resource new ;;
    baseUrl-string) __wmill_complete baseUrl string resource new ;;
    configDir-string) __wmill_complete configDir string resource new ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_resource_push] )) || _wmill_resource_push() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '1:command:_commands'\
    '2:remote_path:->remote_path-string'

  case "$state" in
    workspace-string) __wmill_complete workspace string resource push ;;
    token-string) __wmill_complete token string resource push ;;
    baseUrl-string) __wmill_complete baseUrl string resource push ;;
    configDir-string) __wmill_complete configDir string resource push ;;
    remote_path-string) __wmill_complete remote_path string resource push ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_resource_type] )) || _wmill_resource_type() {

  function _commands() {
    local -a commands
    # shellcheck disable=SC2034
    commands=(
      'list:list all resource types'
      'get:get a resource type'"'"'s details'
      'new:create a new resource type locally'
      'push:push a local resource spec. This overrides any remote versions.'
      'generate-namespace:Create a TypeScript definition file with the RT namespace generated from the resource types'
    )
    _describe 'command' commands
  }

  function _command_args() {
    case "${words[1]}" in
      list) _wmill_resource_type_list ;;
      get) _wmill_resource_type_get ;;
      new) _wmill_resource_type_new ;;
      push) _wmill_resource_type_push ;;
      generate-namespace) _wmill_resource_type_generate_namespace ;;
    esac
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --json)'--json'[Output as JSON (for piping to jq)]' \
    '1:command:_commands' \
    '*::sub command:->command_args'

  case "$state" in
    command_args) _command_args ;;
    workspace-string) __wmill_complete workspace string resource-type ;;
    token-string) __wmill_complete token string resource-type ;;
    baseUrl-string) __wmill_complete baseUrl string resource-type ;;
    configDir-string) __wmill_complete configDir string resource-type ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_resource_type_list] )) || _wmill_resource_type_list() {

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --schema)'--schema'[Show schema in the output]' \
    '(-h --help --json)'--json'[Output as JSON (for piping to jq)]'

  case "$state" in
    workspace-string) __wmill_complete workspace string resource-type list ;;
    token-string) __wmill_complete token string resource-type list ;;
    baseUrl-string) __wmill_complete baseUrl string resource-type list ;;
    configDir-string) __wmill_complete configDir string resource-type list ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_resource_type_get] )) || _wmill_resource_type_get() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --json)'--json'[Output as JSON (for piping to jq)]' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string resource-type get ;;
    token-string) __wmill_complete token string resource-type get ;;
    baseUrl-string) __wmill_complete baseUrl string resource-type get ;;
    configDir-string) __wmill_complete configDir string resource-type get ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_resource_type_new] )) || _wmill_resource_type_new() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string resource-type new ;;
    token-string) __wmill_complete token string resource-type new ;;
    baseUrl-string) __wmill_complete baseUrl string resource-type new ;;
    configDir-string) __wmill_complete configDir string resource-type new ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_resource_type_push] )) || _wmill_resource_type_push() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '1:command:_commands'\
    '2:name:->name-string'

  case "$state" in
    workspace-string) __wmill_complete workspace string resource-type push ;;
    token-string) __wmill_complete token string resource-type push ;;
    baseUrl-string) __wmill_complete baseUrl string resource-type push ;;
    configDir-string) __wmill_complete configDir string resource-type push ;;
    name-string) __wmill_complete name string resource-type push ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_resource_type_generate_namespace] )) || _wmill_resource_type_generate_namespace() {

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string'

  case "$state" in
    workspace-string) __wmill_complete workspace string resource-type generate-namespace ;;
    token-string) __wmill_complete token string resource-type generate-namespace ;;
    baseUrl-string) __wmill_complete baseUrl string resource-type generate-namespace ;;
    configDir-string) __wmill_complete configDir string resource-type generate-namespace ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_user] )) || _wmill_user() {

  function _commands() {
    local -a commands
    # shellcheck disable=SC2034
    commands=(
      'list:List the users of the workspace'
      'add:Create a user'
      'remove:Delete a user'
      'create-token:Create a new API token for the authenticated user'
    )
    _describe 'command' commands
  }

  function _command_args() {
    case "${words[1]}" in
      list) _wmill_user_list ;;
      add) _wmill_user_add ;;
      remove) _wmill_user_remove ;;
      create-token) _wmill_user_create_token ;;
    esac
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '1:command:_commands' \
    '*::sub command:->command_args'

  case "$state" in
    command_args) _command_args ;;
    workspace-string) __wmill_complete workspace string user ;;
    token-string) __wmill_complete token string user ;;
    baseUrl-string) __wmill_complete baseUrl string user ;;
    configDir-string) __wmill_complete configDir string user ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_user_list] )) || _wmill_user_list() {

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --json)'--json'[Output as JSON (for piping to jq)]'

  case "$state" in
    workspace-string) __wmill_complete workspace string user list ;;
    token-string) __wmill_complete token string user list ;;
    baseUrl-string) __wmill_complete baseUrl string user list ;;
    configDir-string) __wmill_complete configDir string user list ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_user_add] )) || _wmill_user_add() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --superadmin)'--superadmin'[Specify to make the new user superadmin.]' \
    '(-h --help --company)'--company'[Specify to set the company of the new user.]:company:->company-string' \
    '(-h --help --name)'--name'[Specify to set the name of the new user.]:name:->name-string' \
    '1:command:_commands'\
    '2::password:->password-string'

  case "$state" in
    workspace-string) __wmill_complete workspace string user add ;;
    token-string) __wmill_complete token string user add ;;
    baseUrl-string) __wmill_complete baseUrl string user add ;;
    configDir-string) __wmill_complete configDir string user add ;;
    company-string) __wmill_complete company string user add ;;
    name-string) __wmill_complete name string user add ;;
    password-string) __wmill_complete password string user add ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_user_remove] )) || _wmill_user_remove() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string user remove ;;
    token-string) __wmill_complete token string user remove ;;
    baseUrl-string) __wmill_complete baseUrl string user remove ;;
    configDir-string) __wmill_complete configDir string user remove ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_user_create_token] )) || _wmill_user_create_token() {

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --email)'--email'[Specify credentials to use for authentication. This will not be stored. It will only be used to exchange for a token with the API server, which will not be stored either.]:email:->email-string' \
    '(-h --help --password)'--password'[Specify credentials to use for authentication. This will not be stored. It will only be used to exchange for a token with the API server, which will not be stored either.]:password:->password-string'

  case "$state" in
    workspace-string) __wmill_complete workspace string user create-token ;;
    token-string) __wmill_complete token string user create-token ;;
    baseUrl-string) __wmill_complete baseUrl string user create-token ;;
    configDir-string) __wmill_complete configDir string user create-token ;;
    email-string) __wmill_complete email string user create-token ;;
    password-string) __wmill_complete password string user create-token ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_variable] )) || _wmill_variable() {

  function _commands() {
    local -a commands
    # shellcheck disable=SC2034
    commands=(
      'list:list all variables'
      'get:get a variable'"'"'s details'
      'new:create a new variable locally'
      'push:Push a local variable spec. This overrides any remote versions.'
      'add:Create a new variable on the remote. This will update the variable if it already exists.'
    )
    _describe 'command' commands
  }

  function _command_args() {
    case "${words[1]}" in
      list) _wmill_variable_list ;;
      get) _wmill_variable_get ;;
      new) _wmill_variable_new ;;
      push) _wmill_variable_push ;;
      add) _wmill_variable_add ;;
    esac
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --json)'--json'[Output as JSON (for piping to jq)]' \
    '1:command:_commands' \
    '*::sub command:->command_args'

  case "$state" in
    command_args) _command_args ;;
    workspace-string) __wmill_complete workspace string variable ;;
    token-string) __wmill_complete token string variable ;;
    baseUrl-string) __wmill_complete baseUrl string variable ;;
    configDir-string) __wmill_complete configDir string variable ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_variable_list] )) || _wmill_variable_list() {

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --json)'--json'[Output as JSON (for piping to jq)]'

  case "$state" in
    workspace-string) __wmill_complete workspace string variable list ;;
    token-string) __wmill_complete token string variable list ;;
    baseUrl-string) __wmill_complete baseUrl string variable list ;;
    configDir-string) __wmill_complete configDir string variable list ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_variable_get] )) || _wmill_variable_get() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --json)'--json'[Output as JSON (for piping to jq)]' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string variable get ;;
    token-string) __wmill_complete token string variable get ;;
    baseUrl-string) __wmill_complete baseUrl string variable get ;;
    configDir-string) __wmill_complete configDir string variable get ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_variable_new] )) || _wmill_variable_new() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string variable new ;;
    token-string) __wmill_complete token string variable new ;;
    baseUrl-string) __wmill_complete baseUrl string variable new ;;
    configDir-string) __wmill_complete configDir string variable new ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_variable_push] )) || _wmill_variable_push() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --plain-secrets)'--plain-secrets'[Push secrets as plain text]' \
    '1:command:_commands'\
    '2:remote_path:->remote_path-string'

  case "$state" in
    workspace-string) __wmill_complete workspace string variable push ;;
    token-string) __wmill_complete token string variable push ;;
    baseUrl-string) __wmill_complete baseUrl string variable push ;;
    configDir-string) __wmill_complete configDir string variable push ;;
    remote_path-string) __wmill_complete remote_path string variable push ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_variable_add] )) || _wmill_variable_add() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --yes)'--yes'[Skip confirmation prompt when updating an existing variable]' \
    '(-h --help --secret)'--secret'[Mark the variable as secret (default when creating a new variable)]' \
    '(-h --help --no-secret)'--no-secret'[Mark the variable as non-secret (when updating, the existing setting is preserved if neither --secret nor --no-secret is passed)]' \
    '(-h --help --description)'--description'[Set the variable description (when updating, the existing description is preserved if not passed)]:description:->description-string' \
    '(-h --help --plain-secrets)'--plain-secrets'[Push secrets as plain text]' \
    '(-h --help --public)'--public'[Legacy option, use --no-secret instead]' \
    '1:command:_commands'\
    '2:remote_path:->remote_path-string'

  case "$state" in
    workspace-string) __wmill_complete workspace string variable add ;;
    token-string) __wmill_complete token string variable add ;;
    baseUrl-string) __wmill_complete baseUrl string variable add ;;
    configDir-string) __wmill_complete configDir string variable add ;;
    description-string) __wmill_complete description string variable add ;;
    remote_path-string) __wmill_complete remote_path string variable add ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_hub] )) || _wmill_hub() {

  function _commands() {
    local -a commands
    # shellcheck disable=SC2034
    commands=(
      'pull:pull any supported definitions. EXPERIMENTAL.'
    )
    _describe 'command' commands
  }

  function _command_args() {
    case "${words[1]}" in
      pull) _wmill_hub_pull ;;
    esac
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '1:command:_commands' \
    '*::sub command:->command_args'

  case "$state" in
    command_args) _command_args ;;
    workspace-string) __wmill_complete workspace string hub ;;
    token-string) __wmill_complete token string hub ;;
    baseUrl-string) __wmill_complete baseUrl string hub ;;
    configDir-string) __wmill_complete configDir string hub ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_hub_pull] )) || _wmill_hub_pull() {

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string'

  case "$state" in
    workspace-string) __wmill_complete workspace string hub pull ;;
    token-string) __wmill_complete token string hub pull ;;
    baseUrl-string) __wmill_complete baseUrl string hub pull ;;
    configDir-string) __wmill_complete configDir string hub pull ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_folder] )) || _wmill_folder() {

  function _commands() {
    local -a commands
    # shellcheck disable=SC2034
    commands=(
      'list:list all folders'
      'get:get a folder'"'"'s details'
      'new:create a new folder locally'
      'push:push a local folder to the remote by name. This overrides any remote versions.'
      'add-missing:create default folder.meta.yaml for all subdirectories of f/ that are missing one'
      'show-rules:Show default_permissioned_as rules for a folder. Use --test-path to see which rule matches a given item path.'
    )
    _describe 'command' commands
  }

  function _command_args() {
    case "${words[1]}" in
      list) _wmill_folder_list ;;
      get) _wmill_folder_get ;;
      new) _wmill_folder_new ;;
      push) _wmill_folder_push ;;
      add-missing) _wmill_folder_add_missing ;;
      show-rules) _wmill_folder_show_rules ;;
    esac
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --json)'--json'[Output as JSON (for piping to jq)]' \
    '1:command:_commands' \
    '*::sub command:->command_args'

  case "$state" in
    command_args) _command_args ;;
    workspace-string) __wmill_complete workspace string folder ;;
    token-string) __wmill_complete token string folder ;;
    baseUrl-string) __wmill_complete baseUrl string folder ;;
    configDir-string) __wmill_complete configDir string folder ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_folder_list] )) || _wmill_folder_list() {

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --json)'--json'[Output as JSON (for piping to jq)]'

  case "$state" in
    workspace-string) __wmill_complete workspace string folder list ;;
    token-string) __wmill_complete token string folder list ;;
    baseUrl-string) __wmill_complete baseUrl string folder list ;;
    configDir-string) __wmill_complete configDir string folder list ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_folder_get] )) || _wmill_folder_get() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --json)'--json'[Output as JSON (for piping to jq)]' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string folder get ;;
    token-string) __wmill_complete token string folder get ;;
    baseUrl-string) __wmill_complete baseUrl string folder get ;;
    configDir-string) __wmill_complete configDir string folder get ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_folder_new] )) || _wmill_folder_new() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --summary)'--summary'[folder summary]:summary:->summary-string' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string folder new ;;
    token-string) __wmill_complete token string folder new ;;
    baseUrl-string) __wmill_complete baseUrl string folder new ;;
    configDir-string) __wmill_complete configDir string folder new ;;
    summary-string) __wmill_complete summary string folder new ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_folder_push] )) || _wmill_folder_push() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string folder push ;;
    token-string) __wmill_complete token string folder push ;;
    baseUrl-string) __wmill_complete baseUrl string folder push ;;
    configDir-string) __wmill_complete configDir string folder push ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_folder_add_missing] )) || _wmill_folder_add_missing() {

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help -y --yes)'{-y,--yes}'[skip confirmation prompt]'

  case "$state" in
    workspace-string) __wmill_complete workspace string folder add-missing ;;
    token-string) __wmill_complete token string folder add-missing ;;
    baseUrl-string) __wmill_complete baseUrl string folder add-missing ;;
    configDir-string) __wmill_complete configDir string folder add-missing ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_folder_show_rules] )) || _wmill_folder_show_rules() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --test-path)'--test-path'[Test which rule matches this item path (e.g. f/prod/jobs/my_script)]:path:->path-string' \
    '(-h --help --json)'--json'[Output as JSON]' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string folder show-rules ;;
    token-string) __wmill_complete token string folder show-rules ;;
    baseUrl-string) __wmill_complete baseUrl string folder show-rules ;;
    configDir-string) __wmill_complete configDir string folder show-rules ;;
    path-string) __wmill_complete path string folder show-rules ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_schedule] )) || _wmill_schedule() {

  function _commands() {
    local -a commands
    # shellcheck disable=SC2034
    commands=(
      'list:list all schedules'
      'get:get a schedule'"'"'s details'
      'new:create a new schedule locally'
      'push:push a local schedule spec. This overrides any remote versions.'
      'enable:Enable a schedule'
      'disable:Disable a schedule'
      'set-permissioned-as:Set the email (run-as user) for a schedule (requires admin or wm_deployers group)'
    )
    _describe 'command' commands
  }

  function _command_args() {
    case "${words[1]}" in
      list) _wmill_schedule_list ;;
      get) _wmill_schedule_get ;;
      new) _wmill_schedule_new ;;
      push) _wmill_schedule_push ;;
      enable) _wmill_schedule_enable ;;
      disable) _wmill_schedule_disable ;;
      set-permissioned-as) _wmill_schedule_set_permissioned_as ;;
    esac
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --json)'--json'[Output as JSON (for piping to jq)]' \
    '1:command:_commands' \
    '*::sub command:->command_args'

  case "$state" in
    command_args) _command_args ;;
    workspace-string) __wmill_complete workspace string schedule ;;
    token-string) __wmill_complete token string schedule ;;
    baseUrl-string) __wmill_complete baseUrl string schedule ;;
    configDir-string) __wmill_complete configDir string schedule ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_schedule_list] )) || _wmill_schedule_list() {

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --json)'--json'[Output as JSON (for piping to jq)]'

  case "$state" in
    workspace-string) __wmill_complete workspace string schedule list ;;
    token-string) __wmill_complete token string schedule list ;;
    baseUrl-string) __wmill_complete baseUrl string schedule list ;;
    configDir-string) __wmill_complete configDir string schedule list ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_schedule_get] )) || _wmill_schedule_get() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --json)'--json'[Output as JSON (for piping to jq)]' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string schedule get ;;
    token-string) __wmill_complete token string schedule get ;;
    baseUrl-string) __wmill_complete baseUrl string schedule get ;;
    configDir-string) __wmill_complete configDir string schedule get ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_schedule_new] )) || _wmill_schedule_new() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string schedule new ;;
    token-string) __wmill_complete token string schedule new ;;
    baseUrl-string) __wmill_complete baseUrl string schedule new ;;
    configDir-string) __wmill_complete configDir string schedule new ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_schedule_push] )) || _wmill_schedule_push() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '1:command:_commands'\
    '2:remote_path:->remote_path-string'

  case "$state" in
    workspace-string) __wmill_complete workspace string schedule push ;;
    token-string) __wmill_complete token string schedule push ;;
    baseUrl-string) __wmill_complete baseUrl string schedule push ;;
    configDir-string) __wmill_complete configDir string schedule push ;;
    remote_path-string) __wmill_complete remote_path string schedule push ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_schedule_enable] )) || _wmill_schedule_enable() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --force)'--force'[Bypass the fork-conflict warning when the parent workspace has the same schedule (acknowledges that both crons will fire)]' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string schedule enable ;;
    token-string) __wmill_complete token string schedule enable ;;
    baseUrl-string) __wmill_complete baseUrl string schedule enable ;;
    configDir-string) __wmill_complete configDir string schedule enable ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_schedule_disable] )) || _wmill_schedule_disable() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string schedule disable ;;
    token-string) __wmill_complete token string schedule disable ;;
    baseUrl-string) __wmill_complete baseUrl string schedule disable ;;
    configDir-string) __wmill_complete configDir string schedule disable ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_schedule_set_permissioned_as] )) || _wmill_schedule_set_permissioned_as() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '1:command:_commands'\
    '2:email:->email-string'

  case "$state" in
    workspace-string) __wmill_complete workspace string schedule set-permissioned-as ;;
    token-string) __wmill_complete token string schedule set-permissioned-as ;;
    baseUrl-string) __wmill_complete baseUrl string schedule set-permissioned-as ;;
    configDir-string) __wmill_complete configDir string schedule set-permissioned-as ;;
    email-string) __wmill_complete email string schedule set-permissioned-as ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_trigger] )) || _wmill_trigger() {

  function _commands() {
    local -a commands
    # shellcheck disable=SC2034
    commands=(
      'list:list all triggers'
      'get:get a trigger'"'"'s details'
      'new:create a new trigger locally'
      'push:push a local trigger spec. This overrides any remote versions.'
      'set-permissioned-as:Set the email (run-as user) for a trigger (requires admin or wm_deployers group)'
    )
    _describe 'command' commands
  }

  function _command_args() {
    case "${words[1]}" in
      list) _wmill_trigger_list ;;
      get) _wmill_trigger_get ;;
      new) _wmill_trigger_new ;;
      push) _wmill_trigger_push ;;
      set-permissioned-as) _wmill_trigger_set_permissioned_as ;;
    esac
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --json)'--json'[Output as JSON (for piping to jq)]' \
    '1:command:_commands' \
    '*::sub command:->command_args'

  case "$state" in
    command_args) _command_args ;;
    workspace-string) __wmill_complete workspace string trigger ;;
    token-string) __wmill_complete token string trigger ;;
    baseUrl-string) __wmill_complete baseUrl string trigger ;;
    configDir-string) __wmill_complete configDir string trigger ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_trigger_list] )) || _wmill_trigger_list() {

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --json)'--json'[Output as JSON (for piping to jq)]'

  case "$state" in
    workspace-string) __wmill_complete workspace string trigger list ;;
    token-string) __wmill_complete token string trigger list ;;
    baseUrl-string) __wmill_complete baseUrl string trigger list ;;
    configDir-string) __wmill_complete configDir string trigger list ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_trigger_get] )) || _wmill_trigger_get() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --json)'--json'[Output as JSON (for piping to jq)]' \
    '(-h --help --kind)'--kind'[Trigger kind (http, websocket, kafka, nats, postgres, mqtt, amqp, sqs, gcp, azure, email). Recommended for faster lookup]:kind:->kind-string' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string trigger get ;;
    token-string) __wmill_complete token string trigger get ;;
    baseUrl-string) __wmill_complete baseUrl string trigger get ;;
    configDir-string) __wmill_complete configDir string trigger get ;;
    kind-string) __wmill_complete kind string trigger get ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_trigger_new] )) || _wmill_trigger_new() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --kind)'--kind'[Trigger kind (required: http, websocket, kafka, nats, postgres, mqtt, amqp, sqs, gcp, azure, email)]:kind:->kind-string' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string trigger new ;;
    token-string) __wmill_complete token string trigger new ;;
    baseUrl-string) __wmill_complete baseUrl string trigger new ;;
    configDir-string) __wmill_complete configDir string trigger new ;;
    kind-string) __wmill_complete kind string trigger new ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_trigger_push] )) || _wmill_trigger_push() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '1:command:_commands'\
    '2:remote_path:->remote_path-string'

  case "$state" in
    workspace-string) __wmill_complete workspace string trigger push ;;
    token-string) __wmill_complete token string trigger push ;;
    baseUrl-string) __wmill_complete baseUrl string trigger push ;;
    configDir-string) __wmill_complete configDir string trigger push ;;
    remote_path-string) __wmill_complete remote_path string trigger push ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_trigger_set_permissioned_as] )) || _wmill_trigger_set_permissioned_as() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --kind)'--kind'[Trigger kind (required: http, websocket, kafka, nats, postgres, mqtt, amqp, sqs, gcp, azure, email)]:kind:->kind-string' \
    '1:command:_commands'\
    '2:email:->email-string'

  case "$state" in
    workspace-string) __wmill_complete workspace string trigger set-permissioned-as ;;
    token-string) __wmill_complete token string trigger set-permissioned-as ;;
    baseUrl-string) __wmill_complete baseUrl string trigger set-permissioned-as ;;
    configDir-string) __wmill_complete configDir string trigger set-permissioned-as ;;
    kind-string) __wmill_complete kind string trigger set-permissioned-as ;;
    email-string) __wmill_complete email string trigger set-permissioned-as ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_dev] )) || _wmill_dev() {

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --includes)'--includes'[Filter paths given a glob pattern or path]:pattern:->pattern-string' \
    '(-h --help --proxy-port)'--proxy-port'[Port for a localhost reverse proxy to the remote Windmill server]:port:->port-number' \
    '(-h --help --path)'--path'[Watch a specific windmill path (e.g., u/admin/my_script or f/my_flow)]:path:->path-string' \
    '(-h --help --no-open)'--no-open'[Do not open the browser automatically]'

  case "$state" in
    workspace-string) __wmill_complete workspace string dev ;;
    token-string) __wmill_complete token string dev ;;
    baseUrl-string) __wmill_complete baseUrl string dev ;;
    configDir-string) __wmill_complete configDir string dev ;;
    pattern-string) __wmill_complete pattern string dev ;;
    port-number) __wmill_complete port number dev ;;
    path-string) __wmill_complete path string dev ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_sync] )) || _wmill_sync() {

  function _commands() {
    local -a commands
    # shellcheck disable=SC2034
    commands=(
      'pull:Pull any remote changes and apply them locally.'
      'push:Push any local changes and apply them remotely.'
    )
    _describe 'command' commands
  }

  function _command_args() {
    case "${words[1]}" in
      pull) _wmill_sync_pull ;;
      push) _wmill_sync_push ;;
    esac
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '1:command:_commands' \
    '*::sub command:->command_args'

  case "$state" in
    command_args) _command_args ;;
    workspace-string) __wmill_complete workspace string sync ;;
    token-string) __wmill_complete token string sync ;;
    baseUrl-string) __wmill_complete baseUrl string sync ;;
    configDir-string) __wmill_complete configDir string sync ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_sync_pull] )) || _wmill_sync_pull() {

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --yes)'--yes'[Pull without needing confirmation]' \
    '(-h --help --dry-run)'--dry-run'[Show changes that would be pulled without actually pushing]' \
    '(-h --help --plain-secrets)'--plain-secrets'[Pull secrets as plain text]' \
    '(-h --help --json)'--json'[Use JSON instead of YAML]' \
    '(-h --help --skip-variables)'--skip-variables'[Skip syncing variables (including secrets)]' \
    '(-h --help --skip-secrets)'--skip-secrets'[Skip syncing only secrets variables]' \
    '(-h --help --include-secrets)'--include-secrets'[Include secrets in sync (overrides skipSecrets in wmill.yaml)]' \
    '(-h --help --skip-resources)'--skip-resources'[Skip syncing  resources]' \
    '(-h --help --skip-resource-types)'--skip-resource-types'[Skip syncing  resource types]' \
    '(-h --help --skip-scripts)'--skip-scripts'[Skip syncing scripts]' \
    '(-h --help --skip-flows)'--skip-flows'[Skip syncing flows]' \
    '(-h --help --skip-apps)'--skip-apps'[Skip syncing apps]' \
    '(-h --help --skip-folders)'--skip-folders'[Skip syncing folders]' \
    '(-h --help --skip-workspace-dependencies)'--skip-workspace-dependencies'[Skip syncing workspace dependencies]' \
    '(-h --help --include-schedules)'--include-schedules'[Include syncing  schedules]' \
    '(-h --help --include-triggers)'--include-triggers'[Include syncing triggers]' \
    '(-h --help --include-users)'--include-users'[Include syncing users]' \
    '(-h --help --include-groups)'--include-groups'[Include syncing groups]' \
    '(-h --help --include-settings)'--include-settings'[Include syncing workspace settings]' \
    '(-h --help --include-datatable-permissions)'--include-datatable-permissions'[With --include-settings, also sync who may connect to each data table as which role]' \
    '(-h --help --include-key)'--include-key'[Include workspace encryption key]' \
    '(-h --help --keep-deleted)'--keep-deleted'[Do not delete local files for items that no longer exist on the remote workspace. Only adds and updates.]' \
    '(-h --help --skip-branch-validation)'--skip-branch-validation'[Skip git branch validation and prompts]' \
    '(-h --help --json-output)'--json-output'[Output results in JSON format]' \
    '(-h --help -i --includes)'{-i,--includes}'[Comma separated patterns to specify which file to take into account (among files that are compatible with windmill). Patterns can include * (any string until '"'"'/'"'"') and ** (any string). Overrides wmill.yaml includes]:patterns:_files' \
    '(-h --help -e --excludes)'{-e,--excludes}'[Comma separated patterns to specify which file to NOT take into account. Overrides wmill.yaml excludes]:patterns:_files' \
    '(-h --help --extra-includes)'--extra-includes'[Comma separated patterns to specify which file to take into account (among files that are compatible with windmill). Patterns can include * (any string until '"'"'/'"'"') and ** (any string). Useful to still take wmill.yaml into account and act as a second pattern to satisfy]:patterns:_files' \
    '(-h --help --repository)'--repository'[Specify repository path (e.g., u/user/repo) when multiple repositories exist]:repo:->repo-string' \
    '(-h --help --promotion)'--promotion'[Use promotionOverrides from the specified branch instead of regular overrides]:branch:->branch-string' \
    '(-h --help --branch --env)'{--branch,--env}'[\[Deprecated: use --workspace\] Override the current git branch/environment]:branch:->branch-string'

  case "$state" in
    workspace-string) __wmill_complete workspace string sync pull ;;
    token-string) __wmill_complete token string sync pull ;;
    baseUrl-string) __wmill_complete baseUrl string sync pull ;;
    configDir-string) __wmill_complete configDir string sync pull ;;
    repo-string) __wmill_complete repo string sync pull ;;
    branch-string) __wmill_complete branch string sync pull ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_sync_push] )) || _wmill_sync_push() {

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --yes)'--yes'[Push without needing confirmation]' \
    '(-h --help --dry-run)'--dry-run'[Show changes that would be pushed without actually pushing]' \
    '(-h --help --plain-secrets)'--plain-secrets'[Push secrets as plain text]' \
    '(-h --help --json)'--json'[Use JSON instead of YAML]' \
    '(-h --help --skip-variables)'--skip-variables'[Skip syncing variables (including secrets)]' \
    '(-h --help --skip-secrets)'--skip-secrets'[Skip syncing only secrets variables]' \
    '(-h --help --include-secrets)'--include-secrets'[Include secrets in sync (overrides skipSecrets in wmill.yaml)]' \
    '(-h --help --skip-resources)'--skip-resources'[Skip syncing  resources]' \
    '(-h --help --skip-resource-types)'--skip-resource-types'[Skip syncing  resource types]' \
    '(-h --help --skip-scripts)'--skip-scripts'[Skip syncing scripts]' \
    '(-h --help --skip-flows)'--skip-flows'[Skip syncing flows]' \
    '(-h --help --skip-apps)'--skip-apps'[Skip syncing apps]' \
    '(-h --help --skip-folders)'--skip-folders'[Skip syncing folders]' \
    '(-h --help --skip-workspace-dependencies)'--skip-workspace-dependencies'[Skip syncing workspace dependencies]' \
    '(-h --help --include-schedules)'--include-schedules'[Include syncing schedules]' \
    '(-h --help --include-triggers)'--include-triggers'[Include syncing triggers]' \
    '(-h --help --include-users)'--include-users'[Include syncing users]' \
    '(-h --help --include-groups)'--include-groups'[Include syncing groups]' \
    '(-h --help --include-settings)'--include-settings'[Include syncing workspace settings]' \
    '(-h --help --include-datatable-permissions)'--include-datatable-permissions'[With --include-settings, also sync who may connect to each data table as which role]' \
    '(-h --help --include-key)'--include-key'[Include workspace encryption key]' \
    '(-h --help --skip-reencrypt-on-key-change)'--skip-reencrypt-on-key-change'[When the pushed encryption key differs from the remote, do NOT re-encrypt existing remote secrets. Only safe if they are already encrypted with the new key (e.g. workspace/instance migration). Default is to re-encrypt.]' \
    '(-h --help --keep-deleted)'--keep-deleted'[Do not delete remote items that no longer exist locally. Only adds and updates.]' \
    '(-h --help --skip-branch-validation)'--skip-branch-validation'[Skip git branch validation and prompts]' \
    '(-h --help --json-output)'--json-output'[Output results in JSON format]' \
    '(-h --help -i --includes)'{-i,--includes}'[Comma separated patterns to specify which file to take into account (among files that are compatible with windmill). Patterns can include * (any string until '"'"'/'"'"') and ** (any string)]:patterns:_files' \
    '(-h --help -e --excludes)'{-e,--excludes}'[Comma separated patterns to specify which file to NOT take into account.]:patterns:_files' \
    '(-h --help --extra-includes)'--extra-includes'[Comma separated patterns to specify which file to take into account (among files that are compatible with windmill). Patterns can include * (any string until '"'"'/'"'"') and ** (any string). Useful to still take wmill.yaml into account and act as a second pattern to satisfy]:patterns:_files' \
    '(-h --help --message)'--message'[Include a message that will be added to all scripts/flows/apps updated during this push]:message:->message-string' \
    '(-h --help --parallel)'--parallel'[Number of changes to process in parallel]:number:->number-string' \
    '(-h --help --repository)'--repository'[Specify repository path (e.g., u/user/repo) when multiple repositories exist]:repo:->repo-string' \
    '(-h --help --branch --env)'{--branch,--env}'[\[Deprecated: use --workspace\] Override the current git branch/environment]:branch:->branch-string' \
    '(-h --help --lint)'--lint'[Run lint validation before pushing]' \
    '(-h --help --locks-required)'--locks-required'[Fail if scripts or flow inline scripts that need locks have no locks]' \
    '(-h --help --auto-metadata)'--auto-metadata'[Automatically regenerate stale metadata (locks and schemas) before pushing]' \
    '(-h --help --accept-overriding-permissioned-as-with-self)'--accept-overriding-permissioned-as-with-self'[Accept that items with a different permissioned_as will be updated with your own user]'

  case "$state" in
    workspace-string) __wmill_complete workspace string sync push ;;
    token-string) __wmill_complete token string sync push ;;
    baseUrl-string) __wmill_complete baseUrl string sync push ;;
    configDir-string) __wmill_complete configDir string sync push ;;
    message-string) __wmill_complete message string sync push ;;
    number-string) __wmill_complete number string sync push ;;
    repo-string) __wmill_complete repo string sync push ;;
    branch-string) __wmill_complete branch string sync push ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_lint] )) || _wmill_lint() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --json)'--json'[Output results in JSON format]' \
    '(-h --help --fail-on-warn)'--fail-on-warn'[Exit with code 1 when warnings are emitted]' \
    '(-h --help --locks-required)'--locks-required'[Fail if scripts or flow inline scripts that need locks have no locks]' \
    '(-h --help -w --watch)'{-w,--watch}'[Watch for file changes and re-lint automatically]' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string lint ;;
    token-string) __wmill_complete token string lint ;;
    baseUrl-string) __wmill_complete baseUrl string lint ;;
    configDir-string) __wmill_complete configDir string lint ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_digest] )) || _wmill_digest() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --json)'--json'[Output the digests as JSON]' \
    '*:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string digest ;;
    token-string) __wmill_complete token string digest ;;
    baseUrl-string) __wmill_complete baseUrl string digest ;;
    configDir-string) __wmill_complete configDir string digest ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_review] )) || _wmill_review() {

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --base)'--base'[The base branch commit. Defaults to the pull_request event'"'"'s base.]:ref:->ref-string' \
    '(-h --help --head)'--head'[The pull request'"'"'s commit. Defaults to the event'"'"'s head, else HEAD.]:ref:->ref-string' \
    '(-h --help --model)'--model'[provider:model to review with. Defaults to the workspace'"'"'s default model.]:model:->model-string' \
    '(-h --help --folder)'--folder'[The repository directory the workspace is synced into, when it is not the root.]:dir:->dir-string' \
    '(-h --help --json)'--json'[Print the review as JSON]' \
    '(-h --help --post)'--post'[Post the review on the pull request. Only `github` is supported.]:target:->target-string' \
    '(-h --help --pr)'--pr'[The pull request number. Defaults to the pull_request event'"'"'s.]:number:->number-number' \
    '(-h --help --fail-on)'--fail-on'[Exit with 1 when a finding is at least this severe: high, medium or low.]:severity:->severity-string'

  case "$state" in
    workspace-string) __wmill_complete workspace string review ;;
    token-string) __wmill_complete token string review ;;
    baseUrl-string) __wmill_complete baseUrl string review ;;
    configDir-string) __wmill_complete configDir string review ;;
    ref-string) __wmill_complete ref string review ;;
    model-string) __wmill_complete model string review ;;
    dir-string) __wmill_complete dir string review ;;
    target-string) __wmill_complete target string review ;;
    number-number) __wmill_complete number number review ;;
    severity-string) __wmill_complete severity string review ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_gitsync_settings] )) || _wmill_gitsync_settings() {

  function _commands() {
    local -a commands
    # shellcheck disable=SC2034
    commands=(
      'pull:Pull git-sync settings from Windmill backend to local wmill.yaml'
      'push:Push git-sync settings from local wmill.yaml to Windmill backend'
      'status:Report how local changes deploy to the workspace (git push vs wmill sync push)'
    )
    _describe 'command' commands
  }

  function _command_args() {
    case "${words[1]}" in
      pull) _wmill_gitsync_settings_pull ;;
      push) _wmill_gitsync_settings_push ;;
      status) _wmill_gitsync_settings_status ;;
    esac
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '1:command:_commands' \
    '*::sub command:->command_args'

  case "$state" in
    command_args) _command_args ;;
    workspace-string) __wmill_complete workspace string gitsync-settings ;;
    token-string) __wmill_complete token string gitsync-settings ;;
    baseUrl-string) __wmill_complete baseUrl string gitsync-settings ;;
    configDir-string) __wmill_complete configDir string gitsync-settings ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_gitsync_settings_pull] )) || _wmill_gitsync_settings_pull() {

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --repository)'--repository'[Specify repository path (e.g., u/user/repo)]:repo:->repo-string' \
    '(-h --help --default)'--default'[Write settings to top-level defaults instead of overrides]' \
    '(-h --help --replace)'--replace'[Replace existing settings (non-interactive mode)]' \
    '(-h --help --override)'--override'[Add branch-specific override (non-interactive mode)]' \
    '(-h --help --diff)'--diff'[Show differences without applying changes]' \
    '(-h --help --json-output)'--json-output'[Output in JSON format]' \
    '(-h --help --with-backend-settings)'--with-backend-settings'[Use provided JSON settings instead of querying backend (for testing)]:json:->json-string' \
    '(-h --help --yes)'--yes'[Skip interactive prompts and use default behavior]' \
    '(-h --help --promotion)'--promotion'[Use promotionOverrides from the specified branch instead of regular overrides]:branch:->branch-string'

  case "$state" in
    workspace-string) __wmill_complete workspace string gitsync-settings pull ;;
    token-string) __wmill_complete token string gitsync-settings pull ;;
    baseUrl-string) __wmill_complete baseUrl string gitsync-settings pull ;;
    configDir-string) __wmill_complete configDir string gitsync-settings pull ;;
    repo-string) __wmill_complete repo string gitsync-settings pull ;;
    json-string) __wmill_complete json string gitsync-settings pull ;;
    branch-string) __wmill_complete branch string gitsync-settings pull ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_gitsync_settings_push] )) || _wmill_gitsync_settings_push() {

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --repository)'--repository'[Specify repository path (e.g., u/user/repo)]:repo:->repo-string' \
    '(-h --help --diff)'--diff'[Show what would be pushed without applying changes]' \
    '(-h --help --json-output)'--json-output'[Output in JSON format]' \
    '(-h --help --with-backend-settings)'--with-backend-settings'[Use provided JSON settings instead of querying backend (for testing)]:json:->json-string' \
    '(-h --help --yes)'--yes'[Skip interactive prompts and use default behavior]' \
    '(-h --help --promotion)'--promotion'[Use promotionOverrides from the specified branch instead of regular overrides]:branch:->branch-string'

  case "$state" in
    workspace-string) __wmill_complete workspace string gitsync-settings push ;;
    token-string) __wmill_complete token string gitsync-settings push ;;
    baseUrl-string) __wmill_complete baseUrl string gitsync-settings push ;;
    configDir-string) __wmill_complete configDir string gitsync-settings push ;;
    repo-string) __wmill_complete repo string gitsync-settings push ;;
    json-string) __wmill_complete json string gitsync-settings push ;;
    branch-string) __wmill_complete branch string gitsync-settings push ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_gitsync_settings_status] )) || _wmill_gitsync_settings_status() {

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --json-output)'--json-output'[Output in JSON format]'

  case "$state" in
    workspace-string) __wmill_complete workspace string gitsync-settings status ;;
    token-string) __wmill_complete token string gitsync-settings status ;;
    baseUrl-string) __wmill_complete baseUrl string gitsync-settings status ;;
    configDir-string) __wmill_complete configDir string gitsync-settings status ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_protection_rules] )) || _wmill_protection_rules() {

  function _commands() {
    local -a commands
    # shellcheck disable=SC2034
    commands=(
      'pull:Pull protection rules from Windmill into protection-rules.yaml for a workspace'
      'push:Push protection rules from protection-rules.yaml to Windmill for a workspace (full reconcile: creates, updates, and deletes)'
    )
    _describe 'command' commands
  }

  function _command_args() {
    case "${words[1]}" in
      pull) _wmill_protection_rules_pull ;;
      push) _wmill_protection_rules_push ;;
    esac
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '1:command:_commands' \
    '*::sub command:->command_args'

  case "$state" in
    command_args) _command_args ;;
    workspace-string) __wmill_complete workspace string protection-rules ;;
    token-string) __wmill_complete token string protection-rules ;;
    baseUrl-string) __wmill_complete baseUrl string protection-rules ;;
    configDir-string) __wmill_complete configDir string protection-rules ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_protection_rules_pull] )) || _wmill_protection_rules_pull() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --all)'--all'[Pull every workspace defined in wmill.yaml]' \
    '(-h --help --dry-run)'--dry-run'[Show what would change without writing the file]' \
    '(-h --help --json-output)'--json-output'[Output in JSON format]' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string protection-rules pull ;;
    token-string) __wmill_complete token string protection-rules pull ;;
    baseUrl-string) __wmill_complete baseUrl string protection-rules pull ;;
    configDir-string) __wmill_complete configDir string protection-rules pull ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_protection_rules_push] )) || _wmill_protection_rules_push() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --all)'--all'[Push every workspace defined in protection-rules.yaml]' \
    '(-h --help --dry-run)'--dry-run'[Show what would change without applying]' \
    '(-h --help --json-output)'--json-output'[Output in JSON format]' \
    '(-h --help --yes)'--yes'[Skip the confirmation prompt (including deletions)]' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string protection-rules push ;;
    token-string) __wmill_complete token string protection-rules push ;;
    baseUrl-string) __wmill_complete baseUrl string protection-rules push ;;
    configDir-string) __wmill_complete configDir string protection-rules push ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_instance] )) || _wmill_instance() {

  function _commands() {
    local -a commands
    # shellcheck disable=SC2034
    commands=(
      'add:Add a new instance'
      'remove:Remove an instance'
      'switch:Switch the current instance'
      'pull:Pull instance settings, users, configs, instance groups and overwrite local'
      'push:Push instance settings, users, configs, group and overwrite remote'
      'whoami:Display information about the currently logged-in user'
      'get-config:Dump the current instance config (global settings + worker configs) as YAML'
      'connect-slack:Non-interactively connect Slack at the instance level using a pre-minted bot token (xoxb-...). Produces the same artifacts as the UI OAuth flow: global_settings '"'"'slack'"'"' row + encrypted f/slack_bot/global_bot_token variable and resource in the admins workspace.'
    )
    _describe 'command' commands
  }

  function _command_args() {
    case "${words[1]}" in
      add) _wmill_instance_add ;;
      remove) _wmill_instance_remove ;;
      switch) _wmill_instance_switch ;;
      pull) _wmill_instance_pull ;;
      push) _wmill_instance_push ;;
      whoami) _wmill_instance_whoami ;;
      get-config) _wmill_instance_get_config ;;
      connect-slack) _wmill_instance_connect_slack ;;
    esac
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '1:command:_commands' \
    '*::sub command:->command_args'

  case "$state" in
    command_args) _command_args ;;
    workspace-string) __wmill_complete workspace string instance ;;
    token-string) __wmill_complete token string instance ;;
    baseUrl-string) __wmill_complete baseUrl string instance ;;
    configDir-string) __wmill_complete configDir string instance ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_instance_add] )) || _wmill_instance_add() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '1:command:_commands'\
    '2::remote:->remote-string'\
    '3::token:->token-string'

  case "$state" in
    workspace-string) __wmill_complete workspace string instance add ;;
    token-string) __wmill_complete token string instance add ;;
    baseUrl-string) __wmill_complete baseUrl string instance add ;;
    configDir-string) __wmill_complete configDir string instance add ;;
    remote-string) __wmill_complete remote string instance add ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_instance_remove] )) || _wmill_instance_remove() {

  function _commands() {
    __wmill_complete instance instance instance remove
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string instance remove ;;
    token-string) __wmill_complete token string instance remove ;;
    baseUrl-string) __wmill_complete baseUrl string instance remove ;;
    configDir-string) __wmill_complete configDir string instance remove ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_instance_switch] )) || _wmill_instance_switch() {

  function _commands() {
    __wmill_complete instance instance instance switch
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string instance switch ;;
    token-string) __wmill_complete token string instance switch ;;
    baseUrl-string) __wmill_complete baseUrl string instance switch ;;
    configDir-string) __wmill_complete configDir string instance switch ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_instance_pull] )) || _wmill_instance_pull() {

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --yes)'--yes'[Pull without needing confirmation]' \
    '(-h --help --dry-run)'--dry-run'[Perform a dry run without making changes]' \
    '(-h --help --skip-users)'--skip-users'[Skip pulling users]' \
    '(-h --help --skip-settings)'--skip-settings'[Skip pulling settings]' \
    '(-h --help --skip-configs)'--skip-configs'[Skip pulling configs (worker groups)]' \
    '(-h --help --skip-groups)'--skip-groups'[Skip pulling instance groups]' \
    '(-h --help --include-workspaces)'--include-workspaces'[Also pull workspaces]' \
    '(-h --help --folder-per-instance)'--folder-per-instance'[Create a folder per instance]' \
    '(-h --help --instance)'--instance'[Name of the instance to pull from, override the active instance]:instance:->instance-string' \
    '(-h --help --prefix)'--prefix'[Prefix of the local workspaces to pull, used to create the folders when using --include-workspaces]:prefix:->prefix-string' \
    '(-h --help --prefix-settings)'--prefix-settings'[Store instance yamls inside prefixed folders when using --prefix and --folder-per-instance]'

  case "$state" in
    workspace-string) __wmill_complete workspace string instance pull ;;
    token-string) __wmill_complete token string instance pull ;;
    baseUrl-string) __wmill_complete baseUrl string instance pull ;;
    configDir-string) __wmill_complete configDir string instance pull ;;
    instance-string) __wmill_complete instance string instance pull ;;
    prefix-string) __wmill_complete prefix string instance pull ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_instance_push] )) || _wmill_instance_push() {

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --yes)'--yes'[Push without needing confirmation]' \
    '(-h --help --dry-run)'--dry-run'[Perform a dry run without making changes]' \
    '(-h --help --skip-users)'--skip-users'[Skip pushing users]' \
    '(-h --help --skip-settings)'--skip-settings'[Skip pushing settings]' \
    '(-h --help --skip-configs)'--skip-configs'[Skip pushing configs (worker groups)]' \
    '(-h --help --skip-groups)'--skip-groups'[Skip pushing instance groups]' \
    '(-h --help --include-workspaces)'--include-workspaces'[Also push workspaces]' \
    '(-h --help --folder-per-instance)'--folder-per-instance'[Create a folder per instance]' \
    '(-h --help --instance)'--instance'[Name of the instance to push to, override the active instance]:instance:->instance-string' \
    '(-h --help --prefix)'--prefix'[Prefix of the local workspaces folders to push]:prefix:->prefix-string' \
    '(-h --help --prefix-settings)'--prefix-settings'[Store instance yamls inside prefixed folders when using --prefix and --folder-per-instance]'

  case "$state" in
    workspace-string) __wmill_complete workspace string instance push ;;
    token-string) __wmill_complete token string instance push ;;
    baseUrl-string) __wmill_complete baseUrl string instance push ;;
    configDir-string) __wmill_complete configDir string instance push ;;
    instance-string) __wmill_complete instance string instance push ;;
    prefix-string) __wmill_complete prefix string instance push ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_instance_whoami] )) || _wmill_instance_whoami() {

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string'

  case "$state" in
    workspace-string) __wmill_complete workspace string instance whoami ;;
    token-string) __wmill_complete token string instance whoami ;;
    baseUrl-string) __wmill_complete baseUrl string instance whoami ;;
    configDir-string) __wmill_complete configDir string instance whoami ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_instance_get_config] )) || _wmill_instance_get_config() {

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help -o --output-file)'{-o,--output-file}'[Write YAML to a file instead of stdout]:file:->file-string' \
    '(-h --help --show-secrets)'--show-secrets'[Include sensitive fields (license key, JWT secret) without prompting]' \
    '(-h --help --instance)'--instance'[Name of the instance, override the active instance]:instance:->instance-string'

  case "$state" in
    workspace-string) __wmill_complete workspace string instance get-config ;;
    token-string) __wmill_complete token string instance get-config ;;
    baseUrl-string) __wmill_complete baseUrl string instance get-config ;;
    configDir-string) __wmill_complete configDir string instance get-config ;;
    file-string) __wmill_complete file string instance get-config ;;
    instance-string) __wmill_complete instance string instance get-config ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_instance_connect_slack] )) || _wmill_instance_connect_slack() {

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --bot-token)'--bot-token'[Slack bot token (xoxb-...)]:bot_token:->bot_token-string' \
    '(-h --help --team-id)'--team-id'[Slack team id]:team_id:->team_id-string' \
    '(-h --help --team-name)'--team-name'[Slack team name]:team_name:->team_name-string' \
    '(-h --help --instance)'--instance'[Instance profile to connect against (defaults to the active instance)]:instance:->instance-string'

  case "$state" in
    workspace-string) __wmill_complete workspace string instance connect-slack ;;
    token-string) __wmill_complete token string instance connect-slack ;;
    baseUrl-string) __wmill_complete baseUrl string instance connect-slack ;;
    configDir-string) __wmill_complete configDir string instance connect-slack ;;
    bot_token-string) __wmill_complete bot_token string instance connect-slack ;;
    team_id-string) __wmill_complete team_id string instance connect-slack ;;
    team_name-string) __wmill_complete team_name string instance connect-slack ;;
    instance-string) __wmill_complete instance string instance connect-slack ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_worker_groups] )) || _wmill_worker_groups() {

  function _commands() {
    local -a commands
    # shellcheck disable=SC2034
    commands=(
      'pull:Pull worker groups (similar to `wmill instance pull --skip-users --skip-settings --skip-groups`)'
      'push:Push worker groups (similar to `wmill instance push --skip-users --skip-settings --skip-groups`)'
    )
    _describe 'command' commands
  }

  function _command_args() {
    case "${words[1]}" in
      pull) _wmill_worker_groups_pull ;;
      push) _wmill_worker_groups_push ;;
    esac
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '1:command:_commands' \
    '*::sub command:->command_args'

  case "$state" in
    command_args) _command_args ;;
    workspace-string) __wmill_complete workspace string worker-groups ;;
    token-string) __wmill_complete token string worker-groups ;;
    baseUrl-string) __wmill_complete baseUrl string worker-groups ;;
    configDir-string) __wmill_complete configDir string worker-groups ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_worker_groups_pull] )) || _wmill_worker_groups_pull() {

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --instance)'--instance'[Name of the instance to push to, override the active instance]' \
    '(-h --help --base-url)'--base-url'[Base url to be passed to the instance settings instead of the local one]' \
    '(-h --help --yes)'--yes'[Pull without needing confirmation]'

  case "$state" in
    workspace-string) __wmill_complete workspace string worker-groups pull ;;
    token-string) __wmill_complete token string worker-groups pull ;;
    configDir-string) __wmill_complete configDir string worker-groups pull ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_worker_groups_push] )) || _wmill_worker_groups_push() {

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --instance)'--instance'[Name of the instance to push to, override the active instance]::instance:->instance-string' \
    '(-h --help --base-url)'--base-url'[If used with --token, will be used as the base url for the instance]::baseUrl:->baseUrl-string' \
    '(-h --help --yes)'--yes'[Push without needing confirmation]'

  case "$state" in
    workspace-string) __wmill_complete workspace string worker-groups push ;;
    token-string) __wmill_complete token string worker-groups push ;;
    configDir-string) __wmill_complete configDir string worker-groups push ;;
    instance-string) __wmill_complete instance string worker-groups push ;;
    baseUrl-string) __wmill_complete baseUrl string worker-groups push ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_workers] )) || _wmill_workers() {

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --instance)'--instance'[Name of the instance to push to, override the active instance]::instance:->instance-string' \
    '(-h --help --base-url)'--base-url'[If used with --token, will be used as the base url for the instance]::baseUrl:->baseUrl-string'

  case "$state" in
    workspace-string) __wmill_complete workspace string workers ;;
    token-string) __wmill_complete token string workers ;;
    configDir-string) __wmill_complete configDir string workers ;;
    instance-string) __wmill_complete instance string workers ;;
    baseUrl-string) __wmill_complete baseUrl string workers ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_queues] )) || _wmill_queues() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --instance)'--instance'[Name of the instance to push to, override the active instance]::instance:->instance-string' \
    '(-h --help --base-url)'--base-url'[If used with --token, will be used as the base url for the instance]::baseUrl:->baseUrl-string' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string queues ;;
    token-string) __wmill_complete token string queues ;;
    configDir-string) __wmill_complete configDir string queues ;;
    instance-string) __wmill_complete instance string queues ;;
    baseUrl-string) __wmill_complete baseUrl string queues ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_dependencies] )) || _wmill_dependencies() {

  function _commands() {
    local -a commands
    # shellcheck disable=SC2034
    commands=(
      'push:Push workspace dependencies from a local file'
    )
    _describe 'command' commands
  }

  function _command_args() {
    case "${words[1]}" in
      push) _wmill_dependencies_push ;;
    esac
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '1:command:_commands' \
    '*::sub command:->command_args'

  case "$state" in
    command_args) _command_args ;;
    workspace-string) __wmill_complete workspace string dependencies ;;
    token-string) __wmill_complete token string dependencies ;;
    baseUrl-string) __wmill_complete baseUrl string dependencies ;;
    configDir-string) __wmill_complete configDir string dependencies ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_dependencies_push] )) || _wmill_dependencies_push() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string dependencies push ;;
    token-string) __wmill_complete token string dependencies push ;;
    baseUrl-string) __wmill_complete baseUrl string dependencies push ;;
    configDir-string) __wmill_complete configDir string dependencies push ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_jobs] )) || _wmill_jobs() {

  function _commands() {
    local -a commands
    # shellcheck disable=SC2034
    commands=(
      'pull:Pull completed and queued jobs from workspace'
      'push:Push completed and queued jobs to workspace'
    )
    _describe 'command' commands
  }

  function _command_args() {
    case "${words[1]}" in
      pull) _wmill_jobs_pull ;;
      push) _wmill_jobs_push ;;
    esac
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '1:command:_commands' \
    '*::sub command:->command_args'

  case "$state" in
    command_args) _command_args ;;
    workspace-string) __wmill_complete workspace string jobs ;;
    token-string) __wmill_complete token string jobs ;;
    baseUrl-string) __wmill_complete baseUrl string jobs ;;
    configDir-string) __wmill_complete configDir string jobs ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_jobs_pull] )) || _wmill_jobs_pull() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help -c --completed-output)'{-c,--completed-output}'[Completed jobs output file (default: completed_jobs.json)]:file:->file-string' \
    '(-h --help -q --queued-output)'{-q,--queued-output}'[Queued jobs output file (default: queued_jobs.json)]:file:->file-string' \
    '(-h --help --skip-worker-check)'--skip-worker-check'[Skip checking for active workers before export]' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string jobs pull ;;
    token-string) __wmill_complete token string jobs pull ;;
    baseUrl-string) __wmill_complete baseUrl string jobs pull ;;
    configDir-string) __wmill_complete configDir string jobs pull ;;
    file-string) __wmill_complete file string jobs pull ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_jobs_push] )) || _wmill_jobs_push() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help -c --completed-file)'{-c,--completed-file}'[Completed jobs input file (default: completed_jobs.json)]:file:->file-string' \
    '(-h --help -q --queued-file)'{-q,--queued-file}'[Queued jobs input file (default: queued_jobs.json)]:file:->file-string' \
    '(-h --help --skip-worker-check)'--skip-worker-check'[Skip checking for active workers before import]' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string jobs push ;;
    token-string) __wmill_complete token string jobs push ;;
    baseUrl-string) __wmill_complete baseUrl string jobs push ;;
    configDir-string) __wmill_complete configDir string jobs push ;;
    file-string) __wmill_complete file string jobs push ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_job] )) || _wmill_job() {

  function _commands() {
    local -a commands
    # shellcheck disable=SC2034
    commands=(
      'list:List recent jobs'
      'get:Get job details. For flows: shows step tree with sub-job IDs'
      'result:Get the result of a completed job (machine-friendly)'
      'logs:Get job logs. For flows: aggregates all step logs'
      'cancel:Cancel a running or queued job'
      'rerun:Re-run a completed job with the same args. Prints the new job UUID on stdout.'
      'restart:Restart a completed flow at a given top-level step. Prints the new flow job UUID on stdout.'
    )
    _describe 'command' commands
  }

  function _command_args() {
    case "${words[1]}" in
      list) _wmill_job_list ;;
      get) _wmill_job_get ;;
      result) _wmill_job_result ;;
      logs) _wmill_job_logs ;;
      cancel) _wmill_job_cancel ;;
      rerun) _wmill_job_rerun ;;
      restart) _wmill_job_restart ;;
    esac
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --json)'--json'[Output as JSON (for piping to jq)]' \
    '(-h --help --script-path)'--script-path'[Filter by exact script/flow path]:scriptPath:->scriptPath-string' \
    '(-h --help --created-by)'--created-by'[Filter by creator username]:createdBy:->createdBy-string' \
    '(-h --help --running)'--running'[Show only running jobs]' \
    '(-h --help --failed)'--failed'[Show only failed jobs]' \
    '(-h --help --success)'--success'[Filter by success status (true/false)]:success:->success-boolean' \
    '(-h --help --limit)'--limit'[Number of jobs to return (default 30, max 100)]:limit:->limit-number' \
    '(-h --help --job-kinds)'--job-kinds'[Filter by job kinds (default: script,flow,singlestepflow)]:jobKinds:->jobKinds-string' \
    '(-h --help --label)'--label'[Filter by job label]:label:->label-string' \
    '(-h --help --all)'--all'[Include sub-jobs (flow steps). By default only top-level jobs are shown]' \
    '(-h --help --parent)'--parent'[Filter by parent job ID (show sub-jobs of a specific flow)]:parent:->parent-string' \
    '(-h --help --is-flow-step)'--is-flow-step'[Show only flow step jobs]' \
    '1:command:_commands' \
    '*::sub command:->command_args'

  case "$state" in
    command_args) _command_args ;;
    workspace-string) __wmill_complete workspace string job ;;
    token-string) __wmill_complete token string job ;;
    baseUrl-string) __wmill_complete baseUrl string job ;;
    configDir-string) __wmill_complete configDir string job ;;
    scriptPath-string) __wmill_complete scriptPath string job ;;
    createdBy-string) __wmill_complete createdBy string job ;;
    success-boolean) __wmill_complete success boolean job ;;
    limit-number) __wmill_complete limit number job ;;
    jobKinds-string) __wmill_complete jobKinds string job ;;
    label-string) __wmill_complete label string job ;;
    parent-string) __wmill_complete parent string job ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_job_list] )) || _wmill_job_list() {

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --json)'--json'[Output as JSON (for piping to jq)]' \
    '(-h --help --script-path)'--script-path'[Filter by exact script/flow path]:scriptPath:->scriptPath-string' \
    '(-h --help --created-by)'--created-by'[Filter by creator username]:createdBy:->createdBy-string' \
    '(-h --help --running)'--running'[Show only running jobs]' \
    '(-h --help --failed)'--failed'[Show only failed jobs]' \
    '(-h --help --success)'--success'[Filter by success status (true/false)]:success:->success-boolean' \
    '(-h --help --limit)'--limit'[Number of jobs to return (default 30, max 100)]:limit:->limit-number' \
    '(-h --help --job-kinds)'--job-kinds'[Filter by job kinds (default: script,flow,singlestepflow)]:jobKinds:->jobKinds-string' \
    '(-h --help --label)'--label'[Filter by job label]:label:->label-string' \
    '(-h --help --all)'--all'[Include sub-jobs (flow steps). By default only top-level jobs are shown]' \
    '(-h --help --parent)'--parent'[Filter by parent job ID (show sub-jobs of a specific flow)]:parent:->parent-string' \
    '(-h --help --is-flow-step)'--is-flow-step'[Show only flow step jobs]'

  case "$state" in
    workspace-string) __wmill_complete workspace string job list ;;
    token-string) __wmill_complete token string job list ;;
    baseUrl-string) __wmill_complete baseUrl string job list ;;
    configDir-string) __wmill_complete configDir string job list ;;
    scriptPath-string) __wmill_complete scriptPath string job list ;;
    createdBy-string) __wmill_complete createdBy string job list ;;
    success-boolean) __wmill_complete success boolean job list ;;
    limit-number) __wmill_complete limit number job list ;;
    jobKinds-string) __wmill_complete jobKinds string job list ;;
    label-string) __wmill_complete label string job list ;;
    parent-string) __wmill_complete parent string job list ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_job_get] )) || _wmill_job_get() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --json)'--json'[Output as JSON (for piping to jq)]' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string job get ;;
    token-string) __wmill_complete token string job get ;;
    baseUrl-string) __wmill_complete baseUrl string job get ;;
    configDir-string) __wmill_complete configDir string job get ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_job_result] )) || _wmill_job_result() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string job result ;;
    token-string) __wmill_complete token string job result ;;
    baseUrl-string) __wmill_complete baseUrl string job result ;;
    configDir-string) __wmill_complete configDir string job result ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_job_logs] )) || _wmill_job_logs() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string job logs ;;
    token-string) __wmill_complete token string job logs ;;
    baseUrl-string) __wmill_complete baseUrl string job logs ;;
    configDir-string) __wmill_complete configDir string job logs ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_job_cancel] )) || _wmill_job_cancel() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --reason)'--reason'[Reason for cancellation]:reason:->reason-string' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string job cancel ;;
    token-string) __wmill_complete token string job cancel ;;
    baseUrl-string) __wmill_complete baseUrl string job cancel ;;
    configDir-string) __wmill_complete configDir string job cancel ;;
    reason-string) __wmill_complete reason string job cancel ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_job_rerun] )) || _wmill_job_rerun() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string job rerun ;;
    token-string) __wmill_complete token string job rerun ;;
    baseUrl-string) __wmill_complete baseUrl string job rerun ;;
    configDir-string) __wmill_complete configDir string job rerun ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_job_restart] )) || _wmill_job_restart() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --step)'--step'[Top-level step id to restart the flow from]:stepId:->stepId-string' \
    '(-h --help --iteration)'--iteration'[For a top-level branchall or for-loop step, the iteration to restart at]:n:->n-number' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string job restart ;;
    token-string) __wmill_complete token string job restart ;;
    baseUrl-string) __wmill_complete baseUrl string job restart ;;
    configDir-string) __wmill_complete configDir string job restart ;;
    stepId-string) __wmill_complete stepId string job restart ;;
    n-number) __wmill_complete n number job restart ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_group] )) || _wmill_group() {

  function _commands() {
    local -a commands
    # shellcheck disable=SC2034
    commands=(
      'list:List all groups in the workspace'
      'get:Get group details and members'
      'create:Create a new group'
      'delete:Delete a group'
      'add-user:Add a user to a group'
      'remove-user:Remove a user from a group'
    )
    _describe 'command' commands
  }

  function _command_args() {
    case "${words[1]}" in
      list) _wmill_group_list ;;
      get) _wmill_group_get ;;
      create) _wmill_group_create ;;
      delete) _wmill_group_delete ;;
      add-user) _wmill_group_add_user ;;
      remove-user) _wmill_group_remove_user ;;
    esac
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --json)'--json'[Output as JSON (for piping to jq)]' \
    '1:command:_commands' \
    '*::sub command:->command_args'

  case "$state" in
    command_args) _command_args ;;
    workspace-string) __wmill_complete workspace string group ;;
    token-string) __wmill_complete token string group ;;
    baseUrl-string) __wmill_complete baseUrl string group ;;
    configDir-string) __wmill_complete configDir string group ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_group_list] )) || _wmill_group_list() {

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --json)'--json'[Output as JSON (for piping to jq)]'

  case "$state" in
    workspace-string) __wmill_complete workspace string group list ;;
    token-string) __wmill_complete token string group list ;;
    baseUrl-string) __wmill_complete baseUrl string group list ;;
    configDir-string) __wmill_complete configDir string group list ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_group_get] )) || _wmill_group_get() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --json)'--json'[Output as JSON (for piping to jq)]' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string group get ;;
    token-string) __wmill_complete token string group get ;;
    baseUrl-string) __wmill_complete baseUrl string group get ;;
    configDir-string) __wmill_complete configDir string group get ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_group_create] )) || _wmill_group_create() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --summary)'--summary'[Group summary/description]:summary:->summary-string' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string group create ;;
    token-string) __wmill_complete token string group create ;;
    baseUrl-string) __wmill_complete baseUrl string group create ;;
    configDir-string) __wmill_complete configDir string group create ;;
    summary-string) __wmill_complete summary string group create ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_group_delete] )) || _wmill_group_delete() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string group delete ;;
    token-string) __wmill_complete token string group delete ;;
    baseUrl-string) __wmill_complete baseUrl string group delete ;;
    configDir-string) __wmill_complete configDir string group delete ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_group_add_user] )) || _wmill_group_add_user() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '1:command:_commands'\
    '2:username:->username-string'

  case "$state" in
    workspace-string) __wmill_complete workspace string group add-user ;;
    token-string) __wmill_complete token string group add-user ;;
    baseUrl-string) __wmill_complete baseUrl string group add-user ;;
    configDir-string) __wmill_complete configDir string group add-user ;;
    username-string) __wmill_complete username string group add-user ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_group_remove_user] )) || _wmill_group_remove_user() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '1:command:_commands'\
    '2:username:->username-string'

  case "$state" in
    workspace-string) __wmill_complete workspace string group remove-user ;;
    token-string) __wmill_complete token string group remove-user ;;
    baseUrl-string) __wmill_complete baseUrl string group remove-user ;;
    configDir-string) __wmill_complete configDir string group remove-user ;;
    username-string) __wmill_complete username string group remove-user ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_audit] )) || _wmill_audit() {

  function _commands() {
    local -a commands
    # shellcheck disable=SC2034
    commands=(
      'list:List audit log entries'
      'get:Get a specific audit log entry'
    )
    _describe 'command' commands
  }

  function _command_args() {
    case "${words[1]}" in
      list) _wmill_audit_list ;;
      get) _wmill_audit_get ;;
    esac
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --json)'--json'[Output as JSON (for piping to jq)]' \
    '(-h --help --username)'--username'[Filter by username]:username:->username-string' \
    '(-h --help --operation)'--operation'[Filter by operation (exact or prefix)]:operation:->operation-string' \
    '(-h --help --action-kind)'--action-kind'[Filter by action kind (Create, Update, Delete, Execute)]:actionKind:->actionKind-string' \
    '(-h --help --before)'--before'[Filter events before this timestamp]:before:->before-string' \
    '(-h --help --after)'--after'[Filter events after this timestamp]:after:->after-string' \
    '(-h --help --limit)'--limit'[Number of entries to return (default 30, max 100)]:limit:->limit-number' \
    '1:command:_commands' \
    '*::sub command:->command_args'

  case "$state" in
    command_args) _command_args ;;
    workspace-string) __wmill_complete workspace string audit ;;
    token-string) __wmill_complete token string audit ;;
    baseUrl-string) __wmill_complete baseUrl string audit ;;
    configDir-string) __wmill_complete configDir string audit ;;
    username-string) __wmill_complete username string audit ;;
    operation-string) __wmill_complete operation string audit ;;
    actionKind-string) __wmill_complete actionKind string audit ;;
    before-string) __wmill_complete before string audit ;;
    after-string) __wmill_complete after string audit ;;
    limit-number) __wmill_complete limit number audit ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_audit_list] )) || _wmill_audit_list() {

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --json)'--json'[Output as JSON (for piping to jq)]' \
    '(-h --help --username)'--username'[Filter by username]:username:->username-string' \
    '(-h --help --operation)'--operation'[Filter by operation (exact or prefix)]:operation:->operation-string' \
    '(-h --help --action-kind)'--action-kind'[Filter by action kind (Create, Update, Delete, Execute)]:actionKind:->actionKind-string' \
    '(-h --help --before)'--before'[Filter events before this timestamp]:before:->before-string' \
    '(-h --help --after)'--after'[Filter events after this timestamp]:after:->after-string' \
    '(-h --help --limit)'--limit'[Number of entries to return (default 30, max 100)]:limit:->limit-number'

  case "$state" in
    workspace-string) __wmill_complete workspace string audit list ;;
    token-string) __wmill_complete token string audit list ;;
    baseUrl-string) __wmill_complete baseUrl string audit list ;;
    configDir-string) __wmill_complete configDir string audit list ;;
    username-string) __wmill_complete username string audit list ;;
    operation-string) __wmill_complete operation string audit list ;;
    actionKind-string) __wmill_complete actionKind string audit list ;;
    before-string) __wmill_complete before string audit list ;;
    after-string) __wmill_complete after string audit list ;;
    limit-number) __wmill_complete limit number audit list ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_audit_get] )) || _wmill_audit_get() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --json)'--json'[Output as JSON (for piping to jq)]' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string audit get ;;
    token-string) __wmill_complete token string audit get ;;
    baseUrl-string) __wmill_complete baseUrl string audit get ;;
    configDir-string) __wmill_complete configDir string audit get ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_token] )) || _wmill_token() {

  function _commands() {
    local -a commands
    # shellcheck disable=SC2034
    commands=(
      'list:List API tokens'
      'create:Create a new API token'
      'delete:Delete a token by its prefix'
    )
    _describe 'command' commands
  }

  function _command_args() {
    case "${words[1]}" in
      list) _wmill_token_list ;;
      create) _wmill_token_create ;;
      delete) _wmill_token_delete ;;
    esac
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --json)'--json'[Output as JSON (for piping to jq)]' \
    '1:command:_commands' \
    '*::sub command:->command_args'

  case "$state" in
    command_args) _command_args ;;
    workspace-string) __wmill_complete workspace string token ;;
    token-string) __wmill_complete token string token ;;
    baseUrl-string) __wmill_complete baseUrl string token ;;
    configDir-string) __wmill_complete configDir string token ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_token_list] )) || _wmill_token_list() {

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --json)'--json'[Output as JSON (for piping to jq)]'

  case "$state" in
    workspace-string) __wmill_complete workspace string token list ;;
    token-string) __wmill_complete token string token list ;;
    baseUrl-string) __wmill_complete baseUrl string token list ;;
    configDir-string) __wmill_complete configDir string token list ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_token_create] )) || _wmill_token_create() {

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --label)'--label'[Token label]:label:->label-string' \
    '(-h --help --expiration)'--expiration'[Token expiration (ISO 8601 timestamp)]:expiration:->expiration-string'

  case "$state" in
    workspace-string) __wmill_complete workspace string token create ;;
    token-string) __wmill_complete token string token create ;;
    baseUrl-string) __wmill_complete baseUrl string token create ;;
    configDir-string) __wmill_complete configDir string token create ;;
    label-string) __wmill_complete label string token create ;;
    expiration-string) __wmill_complete expiration string token create ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_token_delete] )) || _wmill_token_delete() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string token delete ;;
    token-string) __wmill_complete token string token delete ;;
    baseUrl-string) __wmill_complete baseUrl string token delete ;;
    configDir-string) __wmill_complete configDir string token delete ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_trash] )) || _wmill_trash() {

  function _commands() {
    local -a commands
    # shellcheck disable=SC2034
    commands=(
      'list:List trashed items, most recently deleted first'
      'get:Show a trashed item and the data it was deleted with'
      'restore:Put trashed items back at their paths'
    )
    _describe 'command' commands
  }

  function _command_args() {
    case "${words[1]}" in
      list) _wmill_trash_list ;;
      get) _wmill_trash_get ;;
      restore) _wmill_trash_restore ;;
    esac
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --json)'--json'[Output as JSON (for piping to jq)]' \
    '(-h --help --kind)'--kind'[Only items of this kind: script, flow, app, schedule, variable, resource or a trigger kind such as http_trigger]:kind:->kind-string' \
    '(-h --help --limit)'--limit'[Number of items to return (default 100, max 1000)]:limit:->limit-integer' \
    '(-h --help --page)'--page'[Page to return, starting at 1]:page:->page-integer' \
    '1:command:_commands' \
    '*::sub command:->command_args'

  case "$state" in
    command_args) _command_args ;;
    workspace-string) __wmill_complete workspace string trash ;;
    token-string) __wmill_complete token string trash ;;
    baseUrl-string) __wmill_complete baseUrl string trash ;;
    configDir-string) __wmill_complete configDir string trash ;;
    kind-string) __wmill_complete kind string trash ;;
    limit-integer) __wmill_complete limit integer trash ;;
    page-integer) __wmill_complete page integer trash ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_trash_list] )) || _wmill_trash_list() {

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --json)'--json'[Output as JSON (for piping to jq)]' \
    '(-h --help --kind)'--kind'[Only items of this kind: script, flow, app, schedule, variable, resource or a trigger kind such as http_trigger]:kind:->kind-string' \
    '(-h --help --limit)'--limit'[Number of items to return (default 100, max 1000)]:limit:->limit-integer' \
    '(-h --help --page)'--page'[Page to return, starting at 1]:page:->page-integer'

  case "$state" in
    workspace-string) __wmill_complete workspace string trash list ;;
    token-string) __wmill_complete token string trash list ;;
    baseUrl-string) __wmill_complete baseUrl string trash list ;;
    configDir-string) __wmill_complete configDir string trash list ;;
    kind-string) __wmill_complete kind string trash list ;;
    limit-integer) __wmill_complete limit integer trash list ;;
    page-integer) __wmill_complete page integer trash list ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_trash_get] )) || _wmill_trash_get() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --json)'--json'[Output as JSON (for piping to jq)]' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string trash get ;;
    token-string) __wmill_complete token string trash get ;;
    baseUrl-string) __wmill_complete baseUrl string trash get ;;
    configDir-string) __wmill_complete configDir string trash get ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_trash_restore] )) || _wmill_trash_restore() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '*:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string trash restore ;;
    token-string) __wmill_complete token string trash restore ;;
    baseUrl-string) __wmill_complete baseUrl string trash restore ;;
    configDir-string) __wmill_complete configDir string trash restore ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_generate_metadata] )) || _wmill_generate_metadata() {

  function _commands() {
    local -a commands
    # shellcheck disable=SC2034
    commands=(
      'rehash:Refresh wmill-lock.yaml content hashes from the on-disk .lock and .script.yaml without re-resolving dependencies or hitting the backend. Use when those files are already correct and only the hashes need updating: bootstrapping missing entries or recovering from hash drift.'
    )
    _describe 'command' commands
  }

  function _command_args() {
    case "${words[1]}" in
      rehash) _wmill_generate_metadata_rehash ;;
    esac
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --yes)'--yes'[Skip confirmation prompt]' \
    '(-h --help --dry-run)'--dry-run'[Show what would be updated without making changes]' \
    '(-h --help --lock-only)'--lock-only'[Re-generate only the lock files]' \
    '(-h --help --schema-only)'--schema-only'[Re-generate only script schemas (skips flows and apps)]' \
    '(-h --help --skip-scripts)'--skip-scripts'[Skip processing scripts]' \
    '(-h --help --skip-flows)'--skip-flows'[Skip processing flows]' \
    '(-h --help --skip-apps)'--skip-apps'[Skip processing apps]' \
    '(-h --help --strict-folder-boundaries)'--strict-folder-boundaries'[Only update items inside the specified folder (requires folder argument)]' \
    '(-h --help --parallel)'--parallel'[Number of items to process in parallel]:n:->n-number' \
    '(-h --help -i --includes)'{-i,--includes}'[Comma separated patterns to specify which files to include]:patterns:_files' \
    '(-h --help -e --excludes)'{-e,--excludes}'[Comma separated patterns to specify which files to exclude]:patterns:_files' \
    '1:command:_commands' \
    '*::sub command:->command_args'

  case "$state" in
    command_args) _command_args ;;
    workspace-string) __wmill_complete workspace string generate-metadata ;;
    token-string) __wmill_complete token string generate-metadata ;;
    baseUrl-string) __wmill_complete baseUrl string generate-metadata ;;
    configDir-string) __wmill_complete configDir string generate-metadata ;;
    n-number) __wmill_complete n number generate-metadata ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_generate_metadata_rehash] )) || _wmill_generate_metadata_rehash() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --skip-scripts)'--skip-scripts'[Skip processing scripts]' \
    '(-h --help --skip-flows)'--skip-flows'[Skip processing flows]' \
    '(-h --help --skip-apps)'--skip-apps'[Skip processing apps]' \
    '(-h --help --parallel)'--parallel'[Number of items to process in parallel]:n:->n-number' \
    '(-h --help -i --includes)'{-i,--includes}'[Comma separated patterns to specify which files to include]:patterns:_files' \
    '(-h --help -e --excludes)'{-e,--excludes}'[Comma separated patterns to specify which files to exclude]:patterns:_files' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string generate-metadata rehash ;;
    token-string) __wmill_complete token string generate-metadata rehash ;;
    baseUrl-string) __wmill_complete baseUrl string generate-metadata rehash ;;
    configDir-string) __wmill_complete configDir string generate-metadata rehash ;;
    n-number) __wmill_complete n number generate-metadata rehash ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_docs] )) || _wmill_docs() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --json)'--json'[Output results as JSON.]' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string docs ;;
    token-string) __wmill_complete token string docs ;;
    baseUrl-string) __wmill_complete baseUrl string docs ;;
    configDir-string) __wmill_complete configDir string docs ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_config] )) || _wmill_config() {

  function _commands() {
    local -a commands
    # shellcheck disable=SC2034
    commands=(
      'migrate:Migrate wmill.yaml from gitBranches/environments to workspaces format'
    )
    _describe 'command' commands
  }

  function _command_args() {
    case "${words[1]}" in
      migrate) _wmill_config_migrate ;;
    esac
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --json)'--json'[Output as JSON for programmatic consumption]' \
    '1:command:_commands' \
    '*::sub command:->command_args'

  case "$state" in
    command_args) _command_args ;;
    workspace-string) __wmill_complete workspace string config ;;
    token-string) __wmill_complete token string config ;;
    baseUrl-string) __wmill_complete baseUrl string config ;;
    configDir-string) __wmill_complete configDir string config ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_config_migrate] )) || _wmill_config_migrate() {

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string'

  case "$state" in
    workspace-string) __wmill_complete workspace string config migrate ;;
    token-string) __wmill_complete token string config migrate ;;
    baseUrl-string) __wmill_complete baseUrl string config migrate ;;
    configDir-string) __wmill_complete configDir string config migrate ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_datatable] )) || _wmill_datatable() {

  function _commands() {
    local -a commands
    # shellcheck disable=SC2034
    commands=(
      'list:list all datatables in the workspace'
      'run:run a SQL query on a datatable'
      'migrate:manage datatable migrations'
      'create:register a datatable database in the workspace (default: instance-backed '"'"'main'"'"') so scripts can use datatable://<name>'
      'serve:Serve all datatables as a Postgres-wire endpoint (psql, DBeaver, pgAdmin); the client picks the datatable via the database name in its connection string'
      'psql:Start a serve listener and launch psql connected to it'
    )
    _describe 'command' commands
  }

  function _command_args() {
    case "${words[1]}" in
      list) _wmill_datatable_list ;;
      run) _wmill_datatable_run ;;
      migrate) _wmill_datatable_migrate ;;
      create) _wmill_datatable_create ;;
      serve) _wmill_datatable_serve ;;
      psql) _wmill_datatable_psql ;;
    esac
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '1:command:_commands' \
    '*::sub command:->command_args'

  case "$state" in
    command_args) _command_args ;;
    workspace-string) __wmill_complete workspace string datatable ;;
    token-string) __wmill_complete token string datatable ;;
    baseUrl-string) __wmill_complete baseUrl string datatable ;;
    configDir-string) __wmill_complete configDir string datatable ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_datatable_list] )) || _wmill_datatable_list() {

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --json)'--json'[Output as JSON (for piping to jq)]'

  case "$state" in
    workspace-string) __wmill_complete workspace string datatable list ;;
    token-string) __wmill_complete token string datatable list ;;
    baseUrl-string) __wmill_complete baseUrl string datatable list ;;
    configDir-string) __wmill_complete configDir string datatable list ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_datatable_run] )) || _wmill_datatable_run() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help -n --name)'{-n,--name}'[Datatable name (default: main)]:name:->name-string' \
    '(-h --help -s --silent)'{-s,--silent}'[Output only the final result as JSON. Useful for scripting.]' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string datatable run ;;
    token-string) __wmill_complete token string datatable run ;;
    baseUrl-string) __wmill_complete baseUrl string datatable run ;;
    configDir-string) __wmill_complete configDir string datatable run ;;
    name-string) __wmill_complete name string datatable run ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_datatable_migrate] )) || _wmill_datatable_migrate() {

  function _commands() {
    local -a commands
    # shellcheck disable=SC2034
    commands=(
      'new:scaffold a new migration (.up.sql / .down.sql files)'
      'up:apply all pending migrations to the main datatable (or one via --datatable)'
      'down:roll back the most recent migration on the main datatable (or one via --datatable)'
      'status:show applied and pending migrations on the main datatable (or one via --datatable)'
    )
    _describe 'command' commands
  }

  function _command_args() {
    case "${words[1]}" in
      new) _wmill_datatable_migrate_new ;;
      up) _wmill_datatable_migrate_up ;;
      down) _wmill_datatable_migrate_down ;;
      status) _wmill_datatable_migrate_status ;;
    esac
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '1:command:_commands' \
    '*::sub command:->command_args'

  case "$state" in
    command_args) _command_args ;;
    workspace-string) __wmill_complete workspace string datatable migrate ;;
    token-string) __wmill_complete token string datatable migrate ;;
    baseUrl-string) __wmill_complete baseUrl string datatable migrate ;;
    configDir-string) __wmill_complete configDir string datatable migrate ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_datatable_migrate_new] )) || _wmill_datatable_migrate_new() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help -d --datatable)'{-d,--datatable}'[Target datatable (default: main)]:datatable:->datatable-string' \
    '(-h --help -s --schemas)'{-s,--schemas}'[Comma-separated schemas the migration changes, written as its `-- schemas` line. Without it the migration applies to the whole database and every later migration waits for it]:schemas:->schemas-string' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string datatable migrate new ;;
    token-string) __wmill_complete token string datatable migrate new ;;
    baseUrl-string) __wmill_complete baseUrl string datatable migrate new ;;
    configDir-string) __wmill_complete configDir string datatable migrate new ;;
    datatable-string) __wmill_complete datatable string datatable migrate new ;;
    schemas-string) __wmill_complete schemas string datatable migrate new ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_datatable_migrate_up] )) || _wmill_datatable_migrate_up() {

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help -d --datatable)'{-d,--datatable}'[Target datatable (default: main)]:datatable:->datatable-string' \
    '(-h --help --schema)'--schema'[Apply only the pending migrations that declare this schema; refused while an earlier overlapping migration is pending]:schema:->schema-string'

  case "$state" in
    workspace-string) __wmill_complete workspace string datatable migrate up ;;
    token-string) __wmill_complete token string datatable migrate up ;;
    baseUrl-string) __wmill_complete baseUrl string datatable migrate up ;;
    configDir-string) __wmill_complete configDir string datatable migrate up ;;
    datatable-string) __wmill_complete datatable string datatable migrate up ;;
    schema-string) __wmill_complete schema string datatable migrate up ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_datatable_migrate_down] )) || _wmill_datatable_migrate_down() {

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help -d --datatable)'{-d,--datatable}'[Target datatable (default: main)]:datatable:->datatable-string'

  case "$state" in
    workspace-string) __wmill_complete workspace string datatable migrate down ;;
    token-string) __wmill_complete token string datatable migrate down ;;
    baseUrl-string) __wmill_complete baseUrl string datatable migrate down ;;
    configDir-string) __wmill_complete configDir string datatable migrate down ;;
    datatable-string) __wmill_complete datatable string datatable migrate down ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_datatable_migrate_status] )) || _wmill_datatable_migrate_status() {

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help -d --datatable)'{-d,--datatable}'[Target datatable (default: main)]:datatable:->datatable-string' \
    '(-h --help --json)'--json'[Output as JSON (for piping to jq)]'

  case "$state" in
    workspace-string) __wmill_complete workspace string datatable migrate status ;;
    token-string) __wmill_complete token string datatable migrate status ;;
    baseUrl-string) __wmill_complete baseUrl string datatable migrate status ;;
    configDir-string) __wmill_complete configDir string datatable migrate status ;;
    datatable-string) __wmill_complete datatable string datatable migrate status ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_datatable_create] )) || _wmill_datatable_create() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --resource)'--resource'[Back the datatable with an existing postgresql resource path instead of the instance database]:resource:->resource-string' \
    '(-h --help --force)'--force'[Allow adding to a workspace that already has datatables (fork metadata on existing ones is not preserved)]' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string datatable create ;;
    token-string) __wmill_complete token string datatable create ;;
    baseUrl-string) __wmill_complete baseUrl string datatable create ;;
    configDir-string) __wmill_complete configDir string datatable create ;;
    resource-string) __wmill_complete resource string datatable create ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_datatable_serve] )) || _wmill_datatable_serve() {

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --port)'--port'[Port to listen on (default: first free port in 5433-5500)]:port:->port-number' \
    '(-h --help --host)'--host'[Bind address (default: 127.0.0.1)]:host:->host-string' \
    '(-h --help --password)'--password'[Password for Postgres clients (default: generate a random password at startup)]:password:->password-string'

  case "$state" in
    workspace-string) __wmill_complete workspace string datatable serve ;;
    token-string) __wmill_complete token string datatable serve ;;
    baseUrl-string) __wmill_complete baseUrl string datatable serve ;;
    configDir-string) __wmill_complete configDir string datatable serve ;;
    port-number) __wmill_complete port number datatable serve ;;
    host-string) __wmill_complete host string datatable serve ;;
    password-string) __wmill_complete password string datatable serve ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_datatable_psql] )) || _wmill_datatable_psql() {

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help -n --name)'{-n,--name}'[Datatable to connect psql to (default: main)]:name:->name-string' \
    '(-h --help --port)'--port'[Port the proxy listens on (default: first free port in 5433-5500)]:port:->port-number' \
    '(-h --help --host)'--host'[Bind address for the proxy (default: 127.0.0.1)]:host:->host-string' \
    '(-h --help --password)'--password'[Password for the temporary Postgres proxy (default: generate a random password at startup)]:password:->password-string'

  case "$state" in
    workspace-string) __wmill_complete workspace string datatable psql ;;
    token-string) __wmill_complete token string datatable psql ;;
    baseUrl-string) __wmill_complete baseUrl string datatable psql ;;
    configDir-string) __wmill_complete configDir string datatable psql ;;
    name-string) __wmill_complete name string datatable psql ;;
    port-number) __wmill_complete port number datatable psql ;;
    host-string) __wmill_complete host string datatable psql ;;
    password-string) __wmill_complete password string datatable psql ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_pipeline] )) || _wmill_pipeline() {

  function _commands() {
    local -a commands
    # shellcheck disable=SC2034
    commands=(
      'list:list pipeline folders in the workspace'
      'show:render a pipeline folder'"'"'s DAG (sources, lineage, subscriptions) in the terminal'
      'run:run a cascade: from --from (a root OR any mid-DAG model), fan downstream up to the --to end node(s)'
      'docs:generate PIPELINE.md (+ AGENTS.md pointer) describing a folder'"'"'s pipeline graph and datatable schemas, for an editor / agentic loop'
      'dev:Live-preview a data pipeline from local files: watch an `f/<folder>` of `// pipeline` scripts, push the working-tree graph to the dev page, and run the cascade via preview (no deploy).'
    )
    _describe 'command' commands
  }

  function _command_args() {
    case "${words[1]}" in
      list) _wmill_pipeline_list ;;
      show) _wmill_pipeline_show ;;
      run) _wmill_pipeline_run ;;
      docs) _wmill_pipeline_docs ;;
      dev) _wmill_pipeline_dev ;;
    esac
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '1:command:_commands' \
    '*::sub command:->command_args'

  case "$state" in
    command_args) _command_args ;;
    workspace-string) __wmill_complete workspace string pipeline ;;
    token-string) __wmill_complete token string pipeline ;;
    baseUrl-string) __wmill_complete baseUrl string pipeline ;;
    configDir-string) __wmill_complete configDir string pipeline ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_pipeline_list] )) || _wmill_pipeline_list() {

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --json)'--json'[Output as JSON (for piping to jq)]'

  case "$state" in
    workspace-string) __wmill_complete workspace string pipeline list ;;
    token-string) __wmill_complete token string pipeline list ;;
    baseUrl-string) __wmill_complete baseUrl string pipeline list ;;
    configDir-string) __wmill_complete configDir string pipeline list ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_pipeline_show] )) || _wmill_pipeline_show() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --json)'--json'[Output the raw asset graph as JSON]' \
    '(-h --help --local)'--local'[Build the graph from local working-tree files (// pipeline scripts) instead of the deployed workspace — no deploy needed.]' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string pipeline show ;;
    token-string) __wmill_complete token string pipeline show ;;
    baseUrl-string) __wmill_complete baseUrl string pipeline show ;;
    configDir-string) __wmill_complete configDir string pipeline show ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_pipeline_run] )) || _wmill_pipeline_run() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --from)'--from'[Start script (short name or path). May be any node, including a mid-DAG model — that node plus its transitive downstream runs, upstream is NOT re-run (dbt `--select model+`). Defaults to the folder'"'"'s sole schedule/manual root.]:script:->script-string' \
    '(-h --help)'{*--to}'[End node(s) to stop at — script names/paths or asset URIs (e.g. datatable://main/staged). Repeatable or comma-separated. Omit to run the full downstream.]:node:->node-string' \
    '(-h --help --dry-run)'--dry-run'[Print the topological run plan without executing.]' \
    '(-h --help --json)'--json'[Output the plan as JSON (for piping to jq).]' \
    '(-h --help --local)'--local'[Run the local working-tree scripts via preview (no deploy) instead of the deployed versions; the graph is built from local files.]' \
    '(-h --help)'{*--upload}'[Bind an object to a data_upload/webhook entry point so it runs in the cascade, as SCRIPT\[:PARAM\]=SOURCE (SOURCE is a local file or an s3://key). Local files are uploaded to the workspace store; the S3Object param is inferred when the script has exactly one. Repeatable.]:binding:->binding-string' \
    '(-h --help)'{*--arg}'[Pass a plain run arg to a script in the cascade, as SCRIPT:PARAM=VALUE (VALUE is parsed as JSON when possible, else taken as a string — e.g. daily_report:partition=2026-07-02). Repeatable.]:binding:->binding-string' \
    '(-h --help --partition)'--partition'[Partition value for `// partitioned` scripts in the run (e.g. 2026-06-30) — use it to backfill a past slice. With --local, time kinds (daily/hourly/weekly/monthly) default to the current UTC period when omitted; `dynamic` always needs it. Deployed runs without it defer to backend run-start resolution.]:value:->value-string' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string pipeline run ;;
    token-string) __wmill_complete token string pipeline run ;;
    baseUrl-string) __wmill_complete baseUrl string pipeline run ;;
    configDir-string) __wmill_complete configDir string pipeline run ;;
    script-string) __wmill_complete script string pipeline run ;;
    node-string) __wmill_complete node string pipeline run ;;
    binding-string) __wmill_complete binding string pipeline run ;;
    value-string) __wmill_complete value string pipeline run ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_pipeline_docs] )) || _wmill_pipeline_docs() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --local)'--local'[Build the graph from local working-tree files instead of the deployed workspace.]' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string pipeline docs ;;
    token-string) __wmill_complete token string pipeline docs ;;
    baseUrl-string) __wmill_complete baseUrl string pipeline docs ;;
    configDir-string) __wmill_complete configDir string pipeline docs ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_pipeline_dev] )) || _wmill_pipeline_dev() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --port)'--port'[Port for the dev WebSocket server.]:port:->port-number' \
    '(-h --help --no-open)'--no-open'[Do not open the browser automatically.]' \
    '(-h --help --frontend)'--frontend'[Origin serving the /pipeline_dev page (e.g. http://localhost:3000 for a locally-run frontend). Defaults to the workspace remote; use it when the remote'"'"'s deployed frontend predates the dev page.]:origin:->origin-string' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string pipeline dev ;;
    token-string) __wmill_complete token string pipeline dev ;;
    baseUrl-string) __wmill_complete baseUrl string pipeline dev ;;
    configDir-string) __wmill_complete configDir string pipeline dev ;;
    port-number) __wmill_complete port number pipeline dev ;;
    origin-string) __wmill_complete origin string pipeline dev ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_ducklake] )) || _wmill_ducklake() {

  function _commands() {
    local -a commands
    # shellcheck disable=SC2034
    commands=(
      'list:list all ducklakes in the workspace'
      'run:run a SQL query on a ducklake'
    )
    _describe 'command' commands
  }

  function _command_args() {
    case "${words[1]}" in
      list) _wmill_ducklake_list ;;
      run) _wmill_ducklake_run ;;
    esac
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '1:command:_commands' \
    '*::sub command:->command_args'

  case "$state" in
    command_args) _command_args ;;
    workspace-string) __wmill_complete workspace string ducklake ;;
    token-string) __wmill_complete token string ducklake ;;
    baseUrl-string) __wmill_complete baseUrl string ducklake ;;
    configDir-string) __wmill_complete configDir string ducklake ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_ducklake_list] )) || _wmill_ducklake_list() {

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --json)'--json'[Output as JSON (for piping to jq)]'

  case "$state" in
    workspace-string) __wmill_complete workspace string ducklake list ;;
    token-string) __wmill_complete token string ducklake list ;;
    baseUrl-string) __wmill_complete baseUrl string ducklake list ;;
    configDir-string) __wmill_complete configDir string ducklake list ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_ducklake_run] )) || _wmill_ducklake_run() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help -n --name)'{-n,--name}'[Ducklake name (default: main)]:name:->name-string' \
    '(-h --help -s --silent)'{-s,--silent}'[Output only the final result as JSON. Useful for scripting.]' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string ducklake run ;;
    token-string) __wmill_complete token string ducklake run ;;
    baseUrl-string) __wmill_complete baseUrl string ducklake run ;;
    configDir-string) __wmill_complete configDir string ducklake run ;;
    name-string) __wmill_complete name string ducklake run ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_object_storage] )) || _wmill_object_storage() {

  function _commands() {
    local -a commands
    # shellcheck disable=SC2034
    commands=(
      'list:List configured object storages for the workspace (default + secondary).'
      'files:List files in an object storage. Optionally filter by prefix.'
      'upload:Upload a local file to object storage at the given file key.'
      'download:Download an object to a local file (or stdout). Default output path is the basename of the file key in the current directory.'
      'delete:Delete an object from object storage. Prompts for confirmation unless --yes is set.'
      'move:Move an object within the same storage (rename or relocate by key).'
      'info:Show metadata (size, mime, last-modified) for an object.'
      'preview:Preview the contents of an object (text/CSV). Use --bytes-from / --bytes-length to peek at a slice of binary files.'
    )
    _describe 'command' commands
  }

  function _command_args() {
    case "${words[1]}" in
      list) _wmill_object_storage_list ;;
      files|ls) _wmill_object_storage_files ;;
      upload) _wmill_object_storage_upload ;;
      download) _wmill_object_storage_download ;;
      delete) _wmill_object_storage_delete ;;
      move) _wmill_object_storage_move ;;
      info) _wmill_object_storage_info ;;
      preview) _wmill_object_storage_preview ;;
    esac
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '1:command:_commands' \
    '*::sub command:->command_args'

  case "$state" in
    command_args) _command_args ;;
    workspace-string) __wmill_complete workspace string object-storage ;;
    token-string) __wmill_complete token string object-storage ;;
    baseUrl-string) __wmill_complete baseUrl string object-storage ;;
    configDir-string) __wmill_complete configDir string object-storage ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_object_storage_list] )) || _wmill_object_storage_list() {

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --json)'--json'[Output as JSON (for piping to jq)]'

  case "$state" in
    workspace-string) __wmill_complete workspace string object-storage list ;;
    token-string) __wmill_complete token string object-storage list ;;
    baseUrl-string) __wmill_complete baseUrl string object-storage list ;;
    configDir-string) __wmill_complete configDir string object-storage list ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_object_storage_files] )) || _wmill_object_storage_files() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --json)'--json'[Output as JSON (for piping to jq)]' \
    '(-h --help --max-keys)'--max-keys'[Page size (default 100)]:maxKeys:->maxKeys-number' \
    '(-h --help --marker)'--marker'[Pagination marker from a previous response]:marker:->marker-string' \
    '(-h --help --storage)'--storage'[Secondary storage name (omit for the workspace default)]:storage:->storage-string' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string object-storage files ;;
    token-string) __wmill_complete token string object-storage files ;;
    baseUrl-string) __wmill_complete baseUrl string object-storage files ;;
    configDir-string) __wmill_complete configDir string object-storage files ;;
    maxKeys-number) __wmill_complete maxKeys number object-storage files ;;
    marker-string) __wmill_complete marker string object-storage files ;;
    storage-string) __wmill_complete storage string object-storage files ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_object_storage_upload] )) || _wmill_object_storage_upload() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --storage)'--storage'[Secondary storage name]:storage:->storage-string' \
    '(-h --help --content-type)'--content-type'[Content-Type header to set on the object]:contentType:->contentType-string' \
    '(-h --help --content-disposition)'--content-disposition'[Content-Disposition header to set on the object]:contentDisposition:->contentDisposition-string' \
    '1:command:_commands'\
    '2:file_key:->file_key-string'

  case "$state" in
    workspace-string) __wmill_complete workspace string object-storage upload ;;
    token-string) __wmill_complete token string object-storage upload ;;
    baseUrl-string) __wmill_complete baseUrl string object-storage upload ;;
    configDir-string) __wmill_complete configDir string object-storage upload ;;
    storage-string) __wmill_complete storage string object-storage upload ;;
    contentType-string) __wmill_complete contentType string object-storage upload ;;
    contentDisposition-string) __wmill_complete contentDisposition string object-storage upload ;;
    file_key-string) __wmill_complete file_key string object-storage upload ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_object_storage_download] )) || _wmill_object_storage_download() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --storage)'--storage'[Secondary storage name]:storage:->storage-string' \
    '(-h --help --stdout)'--stdout'[Write file contents to stdout instead of a file]' \
    '1:command:_commands'\
    '2::output_path:->output_path-string'

  case "$state" in
    workspace-string) __wmill_complete workspace string object-storage download ;;
    token-string) __wmill_complete token string object-storage download ;;
    baseUrl-string) __wmill_complete baseUrl string object-storage download ;;
    configDir-string) __wmill_complete configDir string object-storage download ;;
    storage-string) __wmill_complete storage string object-storage download ;;
    output_path-string) __wmill_complete output_path string object-storage download ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_object_storage_delete] )) || _wmill_object_storage_delete() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --storage)'--storage'[Secondary storage name]:storage:->storage-string' \
    '(-h --help --yes)'--yes'[Skip the confirmation prompt]' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string object-storage delete ;;
    token-string) __wmill_complete token string object-storage delete ;;
    baseUrl-string) __wmill_complete baseUrl string object-storage delete ;;
    configDir-string) __wmill_complete configDir string object-storage delete ;;
    storage-string) __wmill_complete storage string object-storage delete ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_object_storage_move] )) || _wmill_object_storage_move() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --storage)'--storage'[Secondary storage name]:storage:->storage-string' \
    '1:command:_commands'\
    '2:dest_file_key:->dest_file_key-string'

  case "$state" in
    workspace-string) __wmill_complete workspace string object-storage move ;;
    token-string) __wmill_complete token string object-storage move ;;
    baseUrl-string) __wmill_complete baseUrl string object-storage move ;;
    configDir-string) __wmill_complete configDir string object-storage move ;;
    storage-string) __wmill_complete storage string object-storage move ;;
    dest_file_key-string) __wmill_complete dest_file_key string object-storage move ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_object_storage_info] )) || _wmill_object_storage_info() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --json)'--json'[Output as JSON (for piping to jq)]' \
    '(-h --help --storage)'--storage'[Secondary storage name]:storage:->storage-string' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string object-storage info ;;
    token-string) __wmill_complete token string object-storage info ;;
    baseUrl-string) __wmill_complete baseUrl string object-storage info ;;
    configDir-string) __wmill_complete configDir string object-storage info ;;
    storage-string) __wmill_complete storage string object-storage info ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_object_storage_preview] )) || _wmill_object_storage_preview() {

  function _commands() {
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '(-h --help --storage)'--storage'[Secondary storage name]:storage:->storage-string' \
    '(-h --help --mime)'--mime'[Override the detected mime type (e.g. text/csv)]:mime:->mime-string' \
    '(-h --help --bytes-from)'--bytes-from'[Start offset in bytes]:bytesFrom:->bytesFrom-number' \
    '(-h --help --bytes-length)'--bytes-length'[Number of bytes to read]:bytesLength:->bytesLength-number' \
    '(-h --help --csv-separator)'--csv-separator'[CSV column separator (default ,)]:csvSeparator:->csvSeparator-string' \
    '(-h --help --csv-header)'--csv-header'[Treat the first CSV row as a header]' \
    '1:command:_commands'

  case "$state" in
    workspace-string) __wmill_complete workspace string object-storage preview ;;
    token-string) __wmill_complete token string object-storage preview ;;
    baseUrl-string) __wmill_complete baseUrl string object-storage preview ;;
    configDir-string) __wmill_complete configDir string object-storage preview ;;
    storage-string) __wmill_complete storage string object-storage preview ;;
    mime-string) __wmill_complete mime string object-storage preview ;;
    bytesFrom-number) __wmill_complete bytesFrom number object-storage preview ;;
    bytesLength-number) __wmill_complete bytesLength number object-storage preview ;;
    csvSeparator-string) __wmill_complete csvSeparator string object-storage preview ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_version] )) || _wmill_version() {

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string'

  case "$state" in
    workspace-string) __wmill_complete workspace string version ;;
    token-string) __wmill_complete token string version ;;
    baseUrl-string) __wmill_complete baseUrl string version ;;
    configDir-string) __wmill_complete configDir string version ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_upgrade] )) || _wmill_upgrade() {

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help -l --list-versions)'{-l,--list-versions}'[Show available versions.]' \
    '(-h --help --version)'--version'[The version to upgrade to.]:version:->version-version' \
    '(-h --help -f --force)'{-f,--force}'[Replace current installation even if not out-of-date.]' \
    '(-h --help -v --verbose)'{-v,--verbose}'[Log verbose output.]' \
    '(-h --help --no-spinner)'--no-spinner'[Disable spinner.]'

  case "$state" in
    version-version) __wmill_complete version version upgrade ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_completions] )) || _wmill_completions() {

  function _commands() {
    local -a commands
    # shellcheck disable=SC2034
    commands=(
      'bash:Generate bash completions.'
      'zsh:Generate zsh completions.'
      'fish:Generate fish completions.'
    )
    _describe 'command' commands
  }

  function _command_args() {
    case "${words[1]}" in
      bash) _wmill_completions_bash ;;
      zsh) _wmill_completions_zsh ;;
      fish) _wmill_completions_fish ;;
    esac
  }

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string' \
    '1:command:_commands' \
    '*::sub command:->command_args'

  case "$state" in
    command_args) _command_args ;;
    workspace-string) __wmill_complete workspace string completions ;;
    token-string) __wmill_complete token string completions ;;
    baseUrl-string) __wmill_complete baseUrl string completions ;;
    configDir-string) __wmill_complete configDir string completions ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_completions_bash] )) || _wmill_completions_bash() {

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string'

  case "$state" in
    workspace-string) __wmill_complete workspace string completions bash ;;
    token-string) __wmill_complete token string completions bash ;;
    baseUrl-string) __wmill_complete baseUrl string completions bash ;;
    configDir-string) __wmill_complete configDir string completions bash ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_completions_zsh] )) || _wmill_completions_zsh() {

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string'

  case "$state" in
    workspace-string) __wmill_complete workspace string completions zsh ;;
    token-string) __wmill_complete token string completions zsh ;;
    baseUrl-string) __wmill_complete baseUrl string completions zsh ;;
    configDir-string) __wmill_complete configDir string completions zsh ;;
  esac
}

# shellcheck disable=SC2154
(( $+functions[_wmill_completions_fish] )) || _wmill_completions_fish() {

  _arguments -w -s -S -C \
    '(- *)'{-h,--help}'[Show this help.]' \
    '(-h --help --workspace)'--workspace'[Specify the target workspace. This overrides the default workspace.]:workspace:->workspace-string' \
    '(-h --help --debug --verbose)'{--debug,--verbose}'[Show debug/verbose logs]' \
    '(-h --help --show-diffs)'--show-diffs'[Show diff informations when syncing (may show sensitive informations)]' \
    '(-h --help --token)'--token'[Specify an API token. This will override any stored token.]:token:->token-string' \
    '(-h --help --base-url)'--base-url'[Specify the base URL of the API. If used, --token and --workspace are required and no local remote/workspace already set will be used.]:baseUrl:->baseUrl-string' \
    '(-h --help --config-dir)'--config-dir'[Specify a custom config directory. Overrides WMILL_CONFIG_DIR environment variable and default ~/.config location.]:configDir:->configDir-string'

  case "$state" in
    workspace-string) __wmill_complete workspace string completions fish ;;
    token-string) __wmill_complete token string completions fish ;;
    baseUrl-string) __wmill_complete baseUrl string completions fish ;;
    configDir-string) __wmill_complete configDir string completions fish ;;
  esac
}

# shellcheck disable=SC2154
if [ "${funcstack[1]}" = "_wmill" ]; then
  _wmill "${@}"
else
  compdef _wmill wmill;
fi
