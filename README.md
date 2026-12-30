# dotfiles

```fish
git clone https://github.com/gogmosik/dotfiles ~/.dotfiles
cd ~/.dotfiles
sudo pacman -S --needed - < pkglist.txt
yay -S --needed - < aurlist.txt
stow .
git clone https://github.com/tmux-plugins/tpm ~/.config/tmux/plugins/tpm
git clone https://github.com/alacritty/alacritty-theme ~/.config/alacritty/themes
```

Потом: в tmux `Ctrl+B`, `I`; в vim `:PlugInstall`.
