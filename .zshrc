export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="robbyrussell"
plugins=(git)
source "$ZSH/oh-my-zsh.sh"

export LANG=en_US.UTF-8
export GPG_TTY=$TTY            # $TTY is built in; $(tty) forks

# history: bigger, shared across tabs, no duplicates
HISTSIZE=50000 SAVEHIST=50000
setopt SHARE_HISTORY HIST_IGNORE_ALL_DUPS HIST_IGNORE_SPACE
setopt AUTO_CD                  # type a directory name to cd into it

typeset -U path PATH            # keep PATH entries unique

source ~/.aliases

# PATH (earlier entries win)
export PATH="$HOME/.local/bin:$HOME/.spin/bin:$PATH"

# Node (nvm, .nvmrc handling) is managed by Herd, which adds its own lines.

# machine-specific, untracked (installer lines, work paths)
[ -f ~/.zshrc.local ] && source ~/.zshrc.local
