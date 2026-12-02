#!/bin/bash

pacman -S -y --needed --noconfirm archlinux-keyring
pacman-key --init
pacman-key --populate archlinux
pacman -S -y -y # Refresh package databases

mkdir -p "/mnt/etc/"

cat > "/mnt/etc/vconsole.conf" <<'EOF'
FONT=ter-132b
EOF

pacstrap -K "/mnt/" \
base linux linux-firmware sudo \
grub vim terminus-font amd-ucode