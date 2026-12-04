# macOS dotfiles

I use this repository to set up a new Mac with my dotfiles and development tools.

## Setup

1. Install Homebrew.

   ```sh
   /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
   ```

   Follow the installer's `brew shellenv` instructions before continuing.

2. Install Chezmoi.

   ```sh
   brew install chezmoi
   ```

3. Apply the dotfiles. `chezmoi init --apply` writes the managed files to your home directory and runs the setup scripts.

   ```sh
   chezmoi init --apply pgolm
   ```

4. Register Fish as a login shell and set it as your default shell.

   ```sh
   fish_shell="$(brew --prefix)/bin/fish"
   (
     grep -Fxq "$fish_shell" /etc/shells ||
       printf '%s\n' "$fish_shell" | sudo tee -a /etc/shells >/dev/null
   ) && chsh -s "$fish_shell"
   ```
