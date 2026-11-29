#!/bin/bash

if [[ "$boot_mode" == "UEFI" ]]; then
	# UEFI:
	grub-install \
	--target="x86_64-efi" \
	--efi-directory="/boot/efi/" \
	--bootloader-id="GRUB" \
	--removable \
	--no-nvram
else
	# BIOS:
	grub-install \
	--target="i386-pc" \
	"$disk"
fi

grub-mkconfig -o \
"/boot/grub/grub.cfg"