#!/usr/bin/env bash

paru -S --needed - < ./pkgs/cli.txt
paru -S --needed - < ./pkgs/gui.txt
paru -S --needed - < ./pkgs/aur.txt

# # video editor
# paru -S kdenlive --noconfirm --needed
# # image editor
# paru -S gimp --noconfirm --needed
# # virtual machine for linux, kvm
# paru -S virt-manager --noconfirm --needed
# # slideshow
# paru -S impressive --needed
