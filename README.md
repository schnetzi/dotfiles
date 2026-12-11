# dotfiles

Restore a new Mac in about 30 minutes. Public repo: no secrets, no hostnames, no personal email.

1. Install Homebrew (needs admin) and Xcode CLT, then clone this repo to `~/projects/dotfiles`.
2. Run `./install.sh`. It symlinks the dotfiles (existing files become `*.bak`), installs the Brewfile, oh-my-zsh and nvm.
3. Edit `~/.gitconfig.local` (email, GPG signing key). Template: `.gitconfig.local.example`.
4. Restore `~/.ssh` and the GPG key from your password manager.
5. Add the casks you want to the `Brewfile`.

Never commit: emails, hostnames (`~/.ssh/config`), tokens in `~/.config`, `.zsh_history`, private keys.
