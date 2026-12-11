# Static Homebrew env: `brew shellenv` forks a process on every login shell (~25ms).
if [ -x /opt/homebrew/bin/brew ]; then
  export HOMEBREW_PREFIX=/opt/homebrew HOMEBREW_CELLAR=/opt/homebrew/Cellar HOMEBREW_REPOSITORY=/opt/homebrew
  export PATH="/opt/homebrew/bin:/opt/homebrew/sbin:$PATH"
  export MANPATH="/opt/homebrew/share/man${MANPATH+:$MANPATH}:"
  export INFOPATH="/opt/homebrew/share/info:${INFOPATH:-}"
else
  eval "$(brew shellenv 2>/dev/null)"
fi
export PATH="$PATH:$HOME/.docker/bin"

[ -f ~/.zprofile.local ] && source ~/.zprofile.local
