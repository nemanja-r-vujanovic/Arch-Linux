#!/bin/bash

num=0
for (( i = 0; i < 10; i += 1 )); do
	if [[ -e "/sys/class/power_supply/BAT$i/uevent" ]]; then
		num="$i"
		break
	fi
done

cat > "$HOME/.config/i3status/config" <<EOF
general
{
	output_format = "i3bar"
	interval = 1
}

order += "battery $num"
order += "volume master"
order += "tztime local"

battery "$num"
{
	last_full_capacity = true
	path = "/sys/class/power_supply/BAT$num/uevent"
	format = "BAT: %percentage %status |"
	format_percentage = "%.0f%s"
	status_bat = "(-)"
	status_chr = "(+)"
	format_down = ""
	status_full = ""
	status_idle = ""
	status_unk = ""
}

volume master
{
	device = "pulse"
	format = "VOL: %volume |"
	format_muted = "VOL: 0% |"
}

tztime local
{
	format = "DTM: %A, %d.%m.%Y. – %H:%M:%S |"
}
EOF