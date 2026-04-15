#!/bin/sh

##############################
# SUDO INSTALLATION SCRIPTS
##############################

# On-demand rehash (https://wiki.archlinux.org/title/Zsh#On-demand_rehash)
mkdir -p /etc/pacman.d/hooks/
mkdir -p /var/cache/zsh/
mv ./etc/pacman.d/hooks/zsh.hook /etc/pacman.d/hooks/
