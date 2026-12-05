# Expose installed SDKMAN candidate `current` shims and *_HOME vars at startup
# without paying the ~200ms cost of eagerly sourcing sdkman-init.sh (which is
# lazy-loaded on `sdk` in 20_plugins.sh).
export SDKMAN_DIR="${SDKMAN_DIR:-$HOME/.sdkman}"
if [[ -d "$SDKMAN_DIR/candidates" ]]; then
  for _sdkman_current in "$SDKMAN_DIR"/candidates/*/current(N); do
    if [[ -d "$_sdkman_current" ]]; then
      _sdkman_candidate="${_sdkman_current:h:t}"
      export "${_sdkman_candidate:u}_HOME=$_sdkman_current"
      if [[ -d "$_sdkman_current/bin" ]]; then
        PATH="$_sdkman_current/bin:$PATH"
      else
        PATH="$_sdkman_current:$PATH"
      fi
    fi
  done
  unset _sdkman_current _sdkman_candidate
  export -U PATH
fi

if [[ -f ~/.30_jvm.local ]]; then
	source ~/.30_jvm.local
fi
