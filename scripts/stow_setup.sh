# keep the dotfiles in the home and execute this from the home only
sudo apt update
sudo apt install stow
mkdir -p ~/dotfiles
ls
mkdir -p ~/dotfiles/zsh
mkdir -p ~/dotfiles/starship/.config
mkdir -p ~/dotfiles/kitty/.config/kitty
touch ~/dotfiles/zsh/.zshrc
touch ~/dotfiles/starship/.config/starship.toml
touch ~/dotfiles/kitty/.config/kitty/kitty.conf
cd ~/dotfiles
stow zsh
stow starship
stow kitty
ls -la ~/.zshrc
history -w ./scripts/stow_setup.sh
