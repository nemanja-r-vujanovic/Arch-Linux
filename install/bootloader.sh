#!/bin/bash

# UEFI:
if [[ "$boot_mode" == "UEFI" ]]; then
	grub-install \
	--target="x86_64-efi" \
	--efi-directory="/boot/efi/" \
	--bootloader-id="GRUB" \
	--removable \
	--no-nvram
fi

# BIOS:
grub-install \
--target="i386-pc" \
"$disk"

grub-mkconfig -o \
"/boot/grub/grub.cfg"