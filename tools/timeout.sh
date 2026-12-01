# SPDX-License-Identifier: MIT
# Sourced by the IE64 test scripts: run_timeout SECONDS COMMAND... runs the
# command under timeout(1), or gtimeout(1) where that is the GNU name, or
# without a limit (with a note) where neither exists, as on stock macOS.
if command -v timeout >/dev/null 2>&1; then
	run_timeout() { t=$1; shift; timeout "$t" "$@"; }
elif command -v gtimeout >/dev/null 2>&1; then
	run_timeout() { t=$1; shift; gtimeout "$t" "$@"; }
else
	echo "note: no timeout or gtimeout; compiler hangs will not be caught" >&2
	run_timeout() { shift; "$@"; }
fi
