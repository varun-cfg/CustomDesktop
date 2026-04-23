#!/bin/bash
# The line above tells the OS to execute this using the bash shell.

# 'set -e' tells the script to immediately abort if any command fails, 
# preventing a cascading mess of errors.
set -e 

#Fetching the latest package lists...
sudo apt update

#echo Installing Zsh, and GNOME tweaking tools...
# The '-y' flag automatically answers "yes" to installation prompts
sudo apt install -y zsh gnome-tweaks gnome-shell-extension-manager curl

#echo Installing the Starship prompt binary...
# This downloads the Starship installation script and pipes it directly to the shell
curl -sS https://starship.rs/install.sh | sh -s -- -y

#echo Changing the default shell from bash to zsh...
# 'chsh' changes the shell. $(which zsh) dynamically finds exactly where zsh was installed
chsh -s $(which zsh)

#Restoring GNOME desktop settings and extension configurations
#This will restore the configuration for the extensions installed but will not automatically install the extensions that are required, so the extensions need to be installed manually (list of extensions as of now: burn my windows and blur my shell)
dconf load /org/gnome/ < ~/dotfiles/dconf/gnome-settings.ini
