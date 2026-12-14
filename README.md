# dotfiles

Restore a new Mac in about 30 minutes. Public repo: no secrets, no hostnames, no personal email.

1. Install Homebrew (needs admin) and Xcode CLT, then clone this repo to `~/projects/dotfiles`.
2. Run `./install.sh`. It symlinks the dotfiles (existing files become `*.bak`), installs the Brewfile and oh-my-zsh. Node comes from Herd. Docker Desktop and spin are project tooling and are installed separately (spin: user install into `~/.spin`, latest version; `.zshrc` already has `~/.spin/bin` on PATH).
3. Edit `~/.gitconfig.local` (email, GPG signing key). Template: `.gitconfig.local.example`.
4. Restore `~/.ssh` and the GPG key from your password manager.
5. Add the casks you want to the `Brewfile`.

Machine-specific shell config goes in `~/.zshrc.local` / `~/.zprofile.local` (sourced if present, not tracked).

Never commit: emails, hostnames (`~/.ssh/config`), tokens in `~/.config`, `.zsh_history`, private keys.
