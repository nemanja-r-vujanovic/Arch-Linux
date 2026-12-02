#!/bin/bash

# UEFI:
grub-install \
--target="x86_64-efi" \
--efi-directory="/boot/efi/" \
--bootloader-id="GRUB" \
--removable \
--no-nvram

# BIOS:
grub-install \
--target="i386-pc" \
"$disk"

grub-mkconfig -o \
"/boot/grub/grub.cfg"