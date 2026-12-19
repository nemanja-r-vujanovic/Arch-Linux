#!/bin/bash

# Backlight:
# cd "/sys/class/backlight/amdgpu_bl1/"
# echo "0" | sudo tee "brightness" > "/dev/null"

monitor=$(xrandr | \
	grep -i -w "connected" | \
	awk '{print $1}' | \
	head -n 1 \
)

resolution=$(xrandr | \
	grep "*" | \
	awk '{print $1}' | \
	head -n 1 \
)

xrandr \
--output "$monitor" \
--mode "$resolution"

xrandr \
--output "$monitor" \
--brightness 0.15

xrandr \
--output "$monitor" \
--set "scaling mode" "Full"

redshift \
-m "randr" \
-O 4000