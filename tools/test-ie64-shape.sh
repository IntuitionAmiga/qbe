#!/bin/sh
# SPDX-License-Identifier: MIT
# Loop, triangle and division shapes that the IE64 JIT recognises or that
# must stay cheap.  See jit_ie64_bulk.go and jit_ie64_ifconv.go in the
# Intuition Engine tree.
set -eu

qbe=${1:-./qbe}
tmp=${TMPDIR:-/tmp}/qbe-ie64-shape-$$
trap 'rm -f "$tmp".*' EXIT HUP INT TERM

fail() {
	echo "shape: $*" >&2
	exit 1
}

section() {
	sed -n "/^$2:/,/^\.size $2/p" "$1"
}

"$qbe" -t ie64 -O2 -fno-inline -mbranch-imm -o "$tmp.loops" test/ie64/loop-widen.ssa
"$qbe" -t ie64 -O2 -fno-inline -mbranch-imm -fno-widen-ub -o "$tmp.nowiden" test/ie64/loop-widen.ssa
"$qbe" -t ie64 -O2 -fno-inline -mbranch-imm -o "$tmp.wrap" test/ie64/widen-wrap.ssa
"$qbe" -t ie64 -O2 -fno-inline -mbranch-imm -fno-magic-div -o "$tmp.divoff" test/ie64/div-imm.ssa
"$qbe" -t ie64 -O2 -fno-inline -mbranch-imm -o "$tmp.entry" test/ie64/entry-swap.ssa
"$qbe" -t ie64 -O2 -fno-inline -mbranch-imm -o "$tmp.tri" test/ie64/ifconv-triangle.ssa
"$qbe" -t ie64 -O2 -fno-inline -mbranch-imm -o "$tmp.div" test/ie64/div-imm.ssa
"$qbe" -t ie64 -O2 -fno-inline -mbranch-imm -fmagic-div -o "$tmp.magic" test/ie64/div-imm.ssa

# A signed int counter: one block, no extension, no address arithmetic.
# Fill and zero are STORE, ADD.Q pointer, BNE pointer, end. Copy and
# add of two arrays keep the load and store before the pointer steps.
for name in fill zero cpy add cnt4; do
	section "$tmp.loops" $name | awk -v name=$name '
		/^\.L[0-9]+:/ { inloop = 1; n = 0; next }
		inloop && /^\t/ { body[n++] = $0 }
		inloop && /^\tbne / { exit }
		END {
			if (n < 3) exit 1
			if (body[n-1] !~ /^\tbne r[0-9]+, r[0-9]+, \.L/) exit 2
			if (body[n-2] !~ /^\tadd\.q r[0-9]+, r[0-9]+, #[0-9]+$/) exit 3
			for (i = 0; i < n; i++)
				if (body[i] ~ /sext|lsl|mulu|move/) exit 4
			if (name == "fill" || name == "zero") {
				if (n != 3 || body[0] !~ /^\tstore\.[bl] r[0-9]+, \(r[0-9]+\)$/) exit 5
			}
		}' || fail "$name loop is not a single-block pointer loop"
done

# A counter that the loop also reads keeps one extra add, and no extension.
# Marked signed int counters widen by default; -fno-widen-ub keeps eight or more.
for name in idx szt; do
	section "$tmp.loops" $name | awk '
		/^\.L[0-9]+:/ { inloop = 1; next }
		inloop && /^\t/ { n++; if ($0 ~ /sext|lsl|mulu/) bad = 1 }
		inloop && /^\tb[a-z]+ / { exit }
		END { exit (bad || n != 4) }' || fail "$name loop has more than four instructions"
done
for name in le st2 dn; do
	section "$tmp.loops" $name | awk '
		/^\.L[0-9]+:/ { inloop = 1; next }
		inloop && /^\t/ { n++; if ($0 ~ /sext|lsl|mulu/) bad = 1 }
		inloop && /^\tb[a-z]+ / { exit }
		END { exit (bad || n != 4) }' || fail "$name loop has more than four instructions"
	section "$tmp.nowiden" $name | awk '
		/^\.L[0-9]+:/ { inloop = 1; next }
		inloop && /^\t/ { n++ }
		inloop && /^\tb[a-z]+ / { exit }
		END { exit (n < 7) }' || fail "$name loop shrank with -fno-widen-ub"
done

# Wrap-around that C defines stays: unsigned arithmetic cast to int is not marked.
for name in f g h; do
	section "$tmp.wrap" $name | rg -q "sext\.l" || fail "$name lost its sign extension"
	if section "$tmp.wrap" $name | rg -q "add\.q r[0-9]+, r[0-9]+, #2147483647"; then
		fail "$name folded a wrapping add"
	fi
done

# Reassociation must not turn an unmarked wrap into a marked operation: with
# the marks on or off the loops compile alike.
"$qbe" -t ie64 -O2 -fno-inline -mbranch-imm -o "$tmp.assoc" test/ie64/widen-assoc.ssa
"$qbe" -t ie64 -O2 -fno-inline -mbranch-imm -fno-widen-ub -o "$tmp.assoc2" test/ie64/widen-assoc.ssa
cmp -s "$tmp.assoc" "$tmp.assoc2" || fail "a merged operation kept its no-wrap mark"

# Entry arguments stay in their registers.
if rg -q "move.q r30" "$tmp.entry"; then
	fail "entry register swap"
fi
[ "$(section "$tmp.entry" sel | rg -c '^\t')" -le 5 ] || fail "sel is longer than five instructions"

# Every branch over one instruction jumps to the label that follows it.
for name in inc mn sh ab cl ul; do
	section "$tmp.tri" $name | awk '
		/^\tb[a-z]+ .*\.L[0-9]+$/ { split($0, a, ", "); target = a[length(a)]; state = 1; next }
		state == 1 && /^\.L[0-9]+:/ { state = 2; next }
		state == 2 && /^\t/ { state = 3; next }
		state == 3 && $0 == target ":" { ok = 1 }
		END { exit !ok }' || fail "$name is not a one-instruction triangle"
done

# Division by a constant.
rg -q "divu\.l r1, r1, #10" "$tmp.divoff" || fail "no immediate divu"
rg -q "mod\.l r1, r1, #10" "$tmp.divoff" || fail "no immediate mod"
rg -q "divs\.l r1, r1, #10" "$tmp.divoff" || fail "no immediate divs"
# The default multiplies for a quotient only.
section "$tmp.div" dv | rg -q "mulu\.q r1, r1, #3435973837" || fail "default did not multiply"
rg -q "mod\.l r1, r1, #10" "$tmp.div" || fail "default changed the remainder"
section "$tmp.magic" rm | rg -q "mulu\.q" || fail "-fmagic-div did not convert the remainder"
section "$tmp.magic" dv | rg -q "mulu\.q r1, r1, #3435973837" || fail "-fmagic-div did not multiply"
if section "$tmp.magic" dv | rg -q "divu"; then
	fail "-fmagic-div left a divide"
fi
if section "$tmp.magic" sdv | rg -q "divs"; then
	fail "-fmagic-div left a signed divide"
fi
section "$tmp.magic" ldv | rg -q "divu\.q" || fail "-fmagic-div changed a long division"
echo "IE64 shape tests passed"
