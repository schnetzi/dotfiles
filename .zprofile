eval "$(/opt/homebrew/bin/brew shellenv)"
export PATH="$PATH:$HOME/.docker/bin"

[ -f ~/.zprofile.local ] && source ~/.zprofile.local
