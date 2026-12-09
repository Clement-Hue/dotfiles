# dotfiles

Personal config (zsh, wezterm, nvim, opencode, VS Code) managed with [GNU Stow](https://www.gnu.org/software/stow/).

The repo lives in `~/dotfiles` and mirrors the layout of `$HOME`. Stow creates symlinks from `~` to the files in the repo.

## Install on a new machine

```sh
# 1. Install stow and git
# brew install stow git          # macOS
# sudo apt install stow git    # Debian/Ubuntu

# 2. Clone with submodules (zsh plugins) into ~/dotfiles
git clone --recurse-submodules git@github.com:Clement-Hue/dotfiles.git ~/dotfiles
# if already cloned without submodules:
# git submodule update --init --recursive

# 3. Symlink everything into $HOME
cd ~/dotfiles
stow .
```

The repo is a single stow package (`.`), so the target defaults to the parent directory (`~`). Files listed in `.stow-local-ignore` (`.git`, `.gitmodules`, `README.*`, ...) are not linked.

If stow reports conflicts (existing `~/.zshrc`, etc.), back up or remove those files, then re-run `stow .`. To adopt existing files into the repo instead: `stow --adopt .` (then review with `git diff`).

Preview without changing anything: `stow -nv .`

## Editing

Files in `~` are symlinks, so editing `~/.zshrc` edits `~/dotfiles/.zshrc`. Then commit:

```sh
cd ~/dotfiles
git add -A && git commit -m "Update zshrc" && git push
```

### Adding a new config file

1. Move it into the repo at the same relative path as in `$HOME`, e.g.
   ```sh
   mkdir -p ~/dotfiles/.config/foo
   mv ~/.config/foo/config.toml ~/dotfiles/.config/foo/
   ```
2. Re-run `cd ~/dotfiles && stow .` to create the symlink.
3. Commit and push.

### Removing / unlinking

```sh
cd ~/dotfiles && stow -D .   # remove all symlinks (repo files stay)
```

### After adding or moving files

Run `stow -R .` to restow and refresh links.

### Updating zsh plugins (submodules)

```sh
git submodule update --remote --merge
```
