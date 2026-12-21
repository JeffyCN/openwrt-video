#!/bin/sh -e

if [ "$#" -lt 7 ]; then
	echo "Usage: $0 <syspath> <m0> <m1> <m2> <m3> <m4> <m5>" >&2
	exit 1
fi

SYSPATH="$1"
SYSNAME="$(basename "$SYSPATH")"

DEVNAME_PATH="$SYSPATH/device/name"
if [ -r "$DEVNAME_PATH" ]; then
	NAME="$(cat "$DEVNAME_PATH")"
else
	NAME="$SYSNAME"
fi

# Escape single quotes for safe inclusion inside single-quoted shell strings
NAME_ESC="$(printf '%s' "$NAME" | sed "s/'/'\\\\''/g")"
MATRIX="$2 $3 $4 $5 $6 $7"

OUTPUT="/etc/profile.d/weston-calibration-$SYSNAME.sh"
cat <<EOF >"$OUTPUT"
# Calibration for $SYSPATH
_weston_cal_name='$NAME_ESC'
_weston_cal_new=""
_weston_old_ifs="\$IFS"
IFS=','
for _weston_entry in \$WESTON_TOUCH_CALIBRATION; do
	case "\$_weston_entry" in
		""|"\$_weston_cal_name":*) ;;
		*) _weston_cal_new="\${_weston_cal_new:+\${_weston_cal_new},}\$_weston_entry" ;;
	esac
done
IFS="\$_weston_old_ifs"
export WESTON_TOUCH_CALIBRATION="\${_weston_cal_name}:$MATRIX\${_weston_cal_new:+,\${_weston_cal_new}}"
unset _weston_cal_name _weston_cal_new _weston_old_ifs _weston_entry
EOF

echo "Generated: $OUTPUT"
cat "$OUTPUT"
