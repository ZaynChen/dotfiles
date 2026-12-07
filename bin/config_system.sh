#!/usr/bin/env bash

paru -S nftables network-manager-applet greetd --noconfirm --needed
systemctl enable nftables NetworkManager greetd
systemctl disable NetworkManager-wait-online
paru -S ironbar hyprpolkitagent hyprpaper --noconfirm --needed
systemctl --user enable ironbar hyprpolkitagent hyprpaper
hwclock --systohc
timedatectl set-ntp true

LANG=en_US.UTF-8
LANGUAGE=en_US.UTF-8
xdg-user-dirs-update

# using D-Bus to set Localization of user's session, need relogin
# busctl call org.freedesktop.Accounts /org/freedesktop/Accounts/User$EUID org.freedesktop.Accounts.User SetLanguage s zh_CN.UTF-8

paru -S juliaup --noconfirm --needed
juliaup add release
julia -e 'using Pkg; Pkg.add("LanguageServer")'

paru -S rustup --noconfirm --needed
rustup install stable nightly
