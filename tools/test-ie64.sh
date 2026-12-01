#!/bin/sh

set -eu

bin=${1:-./qbe}
tmp=${TMPDIR:-/tmp}/qbe-ie64-$$.s
expected=${TMPDIR:-/tmp}/qbe-ie64-$$.expected
image=${TMPDIR:-/tmp}/qbe-ie64-$$.ie64
asm=${IE64ASM:-../IntuitionEngine/sdk/bin/ie64asm}
trap 'rm -f "$tmp" "$expected" "$image"' EXIT HUP INT TERM
. "$(dirname "$0")/timeout.sh"

for in in test/ie64/*.ssa
do
	# brimm-*.ssa run twice below: with and without -mbranch-imm.
	case "$(basename "$in")" in
	brimm-*|lpromote-*|profile-*|loop-row.ssa|loop-state.ssa|merge-branches.ssa|inline-calls.ssa|extend-load.ssa) continue ;;
	esac
	gold=${in%.ssa}.s
	printf '%-45s' "$(basename "$in")..."
	# The golden files pin the call sequences of the back end, so they
	# are generated without inlining; inline-*.ssa tests run with it.
	case "$(basename "$in")" in
	inline-*) noinline= ;;
	*) noinline=-fno-inline ;;
	esac
	# Keep the copy-forward regression at the level where the
	# conditional phi survives. Check bitwise lowering at -O2 below.
	case "$(basename "$in")" in
	copy-forward.ssa) level=-O1 ;;
	*) level=-O2 ;;
	esac
	# A compiler hang must fail the check, not stall it.
	run_timeout 60 "$bin" -t ie64 $level $noinline -o "$tmp" "$in"
	cat "$gold" > "$expected"
	if diff -u "$expected" "$tmp"
	then
		echo "[ok]"
	else
		echo "[failed]"
		exit 1
	fi
done

# Signed int counters and division by constants.  The .nowiden.s goldens
# ignore the no-wrap marks, div-magic.all.s converts every w division and
# remainder, div-magic.off.s none.
for spec in loop-widen:-fno-widen-ub:nowiden widen-wrap:-fno-widen-ub:nowiden widen-assoc:-fno-widen-ub:nowiden div-magic:-fmagic-div:all div-magic:-fno-magic-div:off
do
	name=${spec%%:*}
	rest=${spec#*:}
	flag=${rest%%:*}
	suffix=${rest#*:}
	printf '%-45s' "$name.ssa ($flag)..."
	"$bin" -t ie64 -O2 -fno-inline "$flag" -o "$tmp" test/ie64/$name.ssa
	diff -u test/ie64/$name.$suffix.s "$tmp"
	echo "[ok]"
done

printf '%-45s' "copy-forward.ssa (-O2)..."
"$bin" -t ie64 -O2 -fno-inline -o "$tmp" test/ie64/copy-forward.ssa
diff -u test/ie64/copy-forward.o2.s "$tmp"
echo "[ok]"

# Compare-and-branch with an immediate.  The .s golden is the output with
# -mbranch-imm.  The .off.s golden is the output without it and must stay
# the output of the compiler before the option existed.
for in in test/ie64/brimm-*.ssa
do
	for mode in on off
	do
		case $mode in
		on) flag=-mbranch-imm; gold=${in%.ssa}.s ;;
		off) flag=; gold=${in%.ssa}.off.s ;;
		esac
		printf '%-45s' "$(basename "$in") ($mode)..."
		"$bin" -t ie64 -fno-inline $flag -o "$tmp" "$in"
		cat "$gold" > "$expected"
		if diff -u "$expected" "$tmp"
		then
			echo "[ok]"
		else
			echo "[failed]"
			exit 1
		fi
	done
done

# Copying shared compares and addresses to their uses, and reading a stored
# comparison as the comparison.  The .s golden is
# the output with it, as above; the .off.s golden is the output with
# -fno-sink-fuse and is the output of the compiler before the change.
for in in test/ie64/sink-shared-*.ssa test/ie64/bool-compare.ssa
do
	gold=${in%.ssa}.off.s
	printf '%-45s' "$(basename "$in") (-fno-sink-fuse)..."
	"$bin" -t ie64 -fno-inline -fno-sink-fuse -o "$tmp" "$in"
	cat "$gold" > "$expected"
	if diff -u "$expected" "$tmp"
	then
		echo "[ok]"
	else
		echo "[failed]"
		exit 1
	fi
done

# Loop promotion of a memory accumulator.  The .s golden is the output
# with -fstrict-aliasing; the .off.s golden is the output without it.
for in in test/ie64/lpromote-*.ssa
do
	for mode in on off
	do
		case $mode in
		on) flag=-fstrict-aliasing; gold=${in%.ssa}.s ;;
		off) flag=; gold=${in%.ssa}.off.s ;;
		esac
		printf '%-45s' "$(basename "$in") ($mode)..."
		"$bin" -t ie64 -fno-inline $flag -o "$tmp" "$in"
		cat "$gold" > "$expected"
		if diff -u "$expected" "$tmp"
		then
			echo "[ok]"
		else
			echo "[failed]"
			exit 1
		fi
	done
done

# Block layout by a profile.  The .s golden is the output with the .prof
# file beside the input; the .off.s golden is the output without it and must
# stay the output of the compiler before the option existed.  A profile for
# another function leaves the output as it is.
for in in test/ie64/profile-*.ssa
do
	prof=${in%.ssa}.prof
	printf '%-45s' "$(basename "$in") (profile)..."
	"$bin" -t ie64 -fno-inline -fprofile-use="$prof" -o "$tmp" "$in"
	cat "${in%.ssa}.s" > "$expected"
	if diff -u "$expected" "$tmp"
	then
		echo "[ok]"
	else
		echo "[failed]"
		exit 1
	fi
	printf '%-45s' "$(basename "$in") (no profile)..."
	"$bin" -t ie64 -fno-inline -o "$tmp" "$in"
	cat "${in%.ssa}.off.s" > "$expected"
	if diff -u "$expected" "$tmp"
	then
		echo "[ok]"
	else
		echo "[failed]"
		exit 1
	fi
	printf '%-45s' "$(basename "$in") (profile of another function)..."
	printf 'B other 2 997 -1 0\nB other -1 1000 997 2\n' > "$expected"
	"$bin" -t ie64 -fno-inline -fprofile-use="$expected" -o "$tmp" "$in"
	if diff -u "${in%.ssa}.off.s" "$tmp"
	then
		echo "[ok]"
	else
		echo "[failed]"
		exit 1
	fi
	# The same label twice for one function name: the profile cannot say
	# which function it describes, so it is ignored.
	printf 'B pick -1 1000 997 2\nB pick 2 997 -1 0\nB pick 2 3 -1 0\n' > "$expected"
	printf '%-45s' "$(basename "$in") (ambiguous profile)..."
	"$bin" -t ie64 -fno-inline -fprofile-use="$expected" -o "$tmp" "$in"
	if diff -u "${in%.ssa}.off.s" "$tmp"
	then
		echo "[ok]"
	else
		echo "[failed]"
		exit 1
	fi
done

printf '%-45s' 'missing profile file...'
if "$bin" -t ie64 -fprofile-use=/nonexistent/profile -o "$tmp" test/ie64/branch-eq.ssa 2>/dev/null
then
	echo "[failed]"
	exit 1
fi
echo "[ok]"

printf '%-45s' 'huge profile counts...'
printf 'B pick -1 9223372036854775807 9223372036854775807 2\nB pick 1 9223372036854775807 -1 0\nB pick 2 9223372036854775807 -1 0\nB pick 3 9223372036854775807 -1 0\n' > "$expected"
if "$bin" -t ie64 -fno-inline -fprofile-use="$expected" -o "$tmp" test/ie64/profile-hot-successor.ssa
then
	echo "[ok]"
else
	echo "[failed]"
	exit 1
fi

printf '%-45s' 'profile count beyond 64 bits...'
printf 'B pick -1 99999999999999999999 5 2\n' > "$expected"
if "$bin" -t ie64 -fno-inline -fprofile-use="$expected" -o "$tmp" test/ie64/profile-hot-successor.ssa
then
	echo "[ok]"
else
	echo "[failed]"
	exit 1
fi

printf '%-45s' 'profile that is a directory...'
if "$bin" -t ie64 -fprofile-use=. -o "$tmp" test/ie64/profile-hot-successor.ssa 2>/dev/null
then
	echo "[failed]"
	exit 1
fi
echo "[ok]"

printf '%-45s' 'malformed profile line...'
printf 'B pick two\n' > "$expected"
if "$bin" -t ie64 -fprofile-use="$expected" -o "$tmp" test/ie64/branch-eq.ssa 2>/dev/null
then
	echo "[failed]"
	exit 1
fi
echo "[ok]"

printf '%-45s' '-fprofile-use needs the ie64 target...'
if "$bin" -t amd64_sysv -fprofile-use=test/ie64/profile-hot-successor.prof -o "$tmp" test/ie64/branch-eq.ssa 2>/dev/null
then
	echo "[failed]"
	exit 1
fi
echo "[ok]"

printf '%-45s' '-mbranch-imm needs the ie64 target...'
if "$bin" -t amd64_sysv -mbranch-imm -o "$tmp" test/ie64/branch-eq.ssa 2>/dev/null
then
	echo "[failed]"
	exit 1
fi
echo "[ok]"

printf '%-45s' 'legacy IE64 unit-prefix option...'
if "$bin" -t ie64 -fie64-unit-prefix=compat -o "$tmp" test/ie64/branch-eq.ssa
then
	echo "[ok]"
else
	echo "[failed]"
	exit 1
fi

# Copying shared compares to their jumps removes most spilled conditions,
# so this reduced input is compiled without it.
printf '%-45s' 'spilled jnz condition...'
if "$bin" -t ie64 -fno-sink-fuse -o "$tmp" test/ie64/jnz-spilled-cond.ssa.compile && grep -F 'load.l r30' "$tmp" >/dev/null
then
	echo "[ok]"
else
	echo "[failed]"
	exit 1
fi

printf '%-45s' 'initialised IE64 common data...'
if "$bin" -t ie64 -o "$tmp" test/ie64/common-initialized.ssa.invalid 2>"$expected"
then
	echo "[failed]"
	exit 1
fi
if grep -F "invalid common data definition" "$expected" >/dev/null
then
	echo "[ok]"
else
	cat "$expected" >&2
	echo "[failed]"
	exit 1
fi

printf '%-45s' 'nonzero untyped floating constant...'
if "$bin" -t ie64 -o "$tmp" test/ie64/float-untyped-nonzero.ssa.invalid 2>"$expected"
then
	echo "[failed]"
	exit 1
fi
if grep -F "IE64 floating copy has an untyped constant" "$expected" >/dev/null
then
	echo "[ok]"
else
	cat "$expected" >&2
	echo "[failed]"
	exit 1
fi

printf '%-45s' 'IE64 linkage on non-IE64 target...'
if "$bin" -t amd64_sysv -o "$tmp" test/ie64/hidden-linkage.ssa 2>"$expected"
then
	echo "[failed]"
	exit 1
fi
if grep -F "linkage is not supported for target amd64_sysv" "$expected" >/dev/null
then
	echo "[ok]"
else
	cat "$expected" >&2
	echo "[failed]"
	exit 1
fi

for in in test/ie64-invalid-*.ssa.invalid
do
	printf '%-45s' "$(basename "$in")..."
	if "$bin" -t ie64 -o "$tmp" "$in" 2>"$expected"
	then
		echo "[failed]"
		exit 1
	fi
	if grep -E 'IE64 immediate operand (must be an integer constant|is outside the supported range)' \
		"$expected" >/dev/null
	then
		echo "[ok]"
	else
		cat "$expected" >&2
		echo "[failed]"
		exit 1
	fi
done

printf '%-45s' 'private operations on non-IE64 target...'
if "$bin" -t amd64_sysv -o "$tmp" test/ie64/builtins-all.ssa 2>"$expected"
then
	echo "[failed]"
	exit 1
fi
if grep -F "private IE64 operation" "$expected" >/dev/null
then
	echo "[ok]"
else
	cat "$expected" >&2
	echo "[failed]"
	exit 1
fi

if [ -x "$asm" ]
then
	# FIPR and FTRV need an assembler that has the instructions.
	printf '\tfipr f0, (r1), (r2)\n\tftrv (r1), (r2)\n' > "$expected"
	if "$asm" -c -Werror -o "$image" "$expected" >/dev/null 2>&1
	then
		fpvec=1
	else
		fpvec=
		if [ -n "${IE64_REQUIRE_FPVEC:-}" ]
		then
			echo "assembler rejects fipr/ftrv and IE64_REQUIRE_FPVEC is set" >&2
			exit 1
		fi
		echo "assembler has no fipr/ftrv: skipping fpvec-*.s (set IE64_REQUIRE_FPVEC=1 to fail)" >&2
	fi
	for gold in test/ie64/*.s
	do
		case "$(basename "$gold")" in
		fpvec-*|inline-fpvec*) [ -n "$fpvec" ] || continue ;;
		esac
		"$asm" -c -Werror -o "$image" "$gold" >/dev/null
	done
	echo "assembler syntax...                              [ok]"
fi

"$bin" -t ie64 -o "$tmp" test/ie64/branch-eq.ssa
if grep -q '^\.L1:' "$tmp" && grep -q '^\.L2:' "$tmp"
then
	echo "object-local labels...                           [ok]"
else
	echo "object-local labels...                           [failed]"
	exit 1
fi

"$bin" -t ie64 -o "$tmp" test/ie64/wide-spill-align.ssa
if grep -q 'store.q r[0-9]*, 8(r31)' "$tmp" && ! grep -q 'store.q r[0-9]*, 4(r31)' "$tmp"
then
	echo "wide spills after four-byte locals...             [ok]"
else
	echo "wide spills after four-byte locals...             [failed]"
	exit 1
fi
