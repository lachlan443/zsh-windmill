# Windmill Zsh Plugin
if ! command -v wmill &> /dev/null; then
  return
fi

function windmill_is_project() {
  local current_dir="$PWD"
  
  while [[ "$current_dir" != "/" ]]; do
    if [[ -f "$current_dir/wmill.yaml" ]] || [[ -f "$current_dir/wmill-lock.yaml" ]]; then
      return 0
    fi
    current_dir="$(dirname "$current_dir")"
  done
  
  return 1
}

function windmill_current_workspace() {
  if ! windmill_is_project; then
    return 1
  fi
  
  local active_file
  
  if [[ "$(uname -s)" == "Darwin" ]]; then
    active_file="$HOME/Library/Preferences/windmill/activeWorkspace"
  else
    active_file="${XDG_CONFIG_HOME:-$HOME/.config}/windmill/activeWorkspace"
  fi
  
  if [[ -f "$active_file" ]]; then
    local workspace
    workspace=$(head -n 1 "$active_file" | tr -d '\n\r')
    if [[ -n "$workspace" ]]; then
      echo -n "$workspace"
      return 0
    fi
  fi
  
  return 1
}

function _omz_windmill_prompt_info() {
  if ! windmill_is_project; then
    return 0
  fi

  local workspace=$(windmill_current_workspace)
  
  if [[ -n "$workspace" ]]; then
    if [[ -n "$ZSH_THEME_WINDMILL_PROMPT_PREFIX" ]]; then
      echo -n "${ZSH_THEME_WINDMILL_PROMPT_PREFIX}${workspace}${ZSH_THEME_WINDMILL_PROMPT_SUFFIX}"
    else
      echo -n " %F{blue}wmill:(%F{yellow}${workspace}%F{blue}) %f"
    fi
  fi
}

function windmill_prompt_info() {
  _omz_windmill_prompt_info
}

# Aliases
alias wm='wmill'
alias wmv='wmill version'
alias wmu='wmill upgrade'
alias wmi='wmill init'


alias wmw='wmill workspace'
alias wmwa='wmill workspace add'
alias wmws='wmill workspace switch'
alias wmwr='wmill workspace remove'
alias wmww='wmill workspace whoami'
alias wmwb='wmill workspace bind'
alias wmwu='wmill workspace unbind'


alias wmsp='wmill sync pull'
alias wmsl='wmill sync push'
alias wms='wmill sync'


alias wmsc='wmill script'
alias wmscp='wmill script push'
alias wmscs='wmill script show'
alias wmscr='wmill script run'
alias wmscb='wmill script bootstrap'
alias wmscg='wmill script generate-metadata'


alias wmf='wmill flow'
alias wmfp='wmill flow push'
alias wmfr='wmill flow run'
alias wmfb='wmill flow bootstrap'
alias wmfgl='wmill flow generate-locks --yes'

alias wma='wmill app'
alias wmap='wmill app push'

alias wmr='wmill resource'
alias wmrp='wmill resource push'

alias wmrtl='wmill resource-type list'
alias wmrtp='wmill resource-type push'

alias wmva='wmill variable add'
alias wmvp='wmill variable push'

alias wmschp='wmill schedule push'

alias wmua='wmill user add'
alias wmur='wmill user remove'
alias wmuct='wmill user create-token'

alias wmd='wmill dev'

alias wmh='wmill hub'
alias wmhp='wmill hub pull'

alias wmfol='wmill folder'
alias wmfolp='wmill folder push'

alias wmt='wmill trigger'
alias wmtp='wmill trigger push'

alias wmc='wmill completions'
alias wmcb='wmill completions bash'
alias wmcf='wmill completions fish'
alias wmcz='wmill completions zsh'

alias wmwg='wmill worker-groups'
alias wmwgp='wmill worker-groups pull'
alias wmwgl='wmill worker-groups push'
alias wmwrk='wmill workers'
alias wmq='wmill queues'

alias wmin='wmill instance'
alias wmina='wmill instance add'
alias wminr='wmill instance remove'
alias wmins='wmill instance switch'
alias wminp='wmill instance pull'
alias wminl='wmill instance push'
alias wminw='wmill instance whoami'

alias wmg='wmill gitsync-settings'
alias wmgp='wmill gitsync-settings pull'
alias wmgl='wmill gitsync-settings push'

alias wmaa='wmill script generate-metadata && wmill sync push'
alias wmfa='wmill flow generate-locks --yes && wmill sync push'
alias wmup='wmill sync pull && wmill sync push'

alias wmst='wmill sync pull --dry-run 2>/dev/null || echo "No changes to pull"'
