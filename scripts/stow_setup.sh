# keep the dotfiles in the home and execute this from the home only
sudo apt update
sudo apt install stow
mkdir -p ~/dotfiles
ls
mkdir -p ~/dotfiles/zsh
mkdir -p ~/dotfiles/starship/.config
touch ~/dotfiles/zsh/.zshrc
touch ~/dotfiles/starship/.config/starship.toml
cd ~/dotfiles
stow zsh
stow starship
ls -la ~/.zshrc
