export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="robbyrussell"
plugins=(git)
source "$ZSH/oh-my-zsh.sh"

export LANG=en_US.UTF-8
export GPG_TTY=$(tty)

source ~/.aliases

# PATH (earlier entries win)
export PATH="$HOME/.local/bin:$HOME/.spin/bin:$PATH"

# Node (nvm, .nvmrc handling) is managed by Herd, which adds its own lines.

# machine-specific, untracked (installer lines, work paths)
[ -f ~/.zshrc.local ] && source ~/.zshrc.local
