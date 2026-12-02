#!/bin/sh
# SPDX-License-Identifier: MIT
# Loop, triangle and division shapes that the IE64 JIT recognises or that
# must stay cheap.  See jit_ie64_bulk.go and jit_ie64_ifconv.go in the
# Intuition Engine tree.
set -eu

. "$(dirname "$0")/timeout.sh"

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
for name in idx; do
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

# size_t and long counters, and post-increment pointers, reach the same
# shape: loads and stores at displacement 0, one add per pointer, one exit.
"$qbe" -t ie64 -O2 -fno-inline -mbranch-imm -o "$tmp.size" test/ie64/loop-size.ssa
for name in bzero8 pinc pcpy; do
	section "$tmp.size" $name | awk '
		/^\.L[0-9]+:/ { inloop = 1; next }
		inloop && /^\t/ { n++; if ($0 ~ /sext|lsl|mulu|move|\(r[0-9]+\)/ == 0 && $0 ~ /load|store/) bad = 1
			if ($0 ~ /move|lsl|sext/) bad = 1
			if ($0 ~ /(load|store)[.a-z]* r[0-9]+, [0-9]+\(/) bad = 1 }
		inloop && /^\tb[a-z]+ / { exit }
		END { exit (bad || n == 0) }' || fail "$name is not a displacement-0 pointer loop"
done
# Only one compare and branch closes a pointer loop, with an end pointer.
for name in bzero8; do
	section "$tmp.size" $name | rg -q "^\tbne r[0-9]+, r[0-9]+, " || fail "$name has no end-pointer exit"
done
# A counter that the loop or its caller reads keeps its index.
section "$tmp.size" after | rg -q "bhi" || fail "after lost its counter"
section "$tmp.size" uses | rg -q "bhi" || fail "uses lost its counter"

# A long counter whose scaled end offset could wrap keeps its index.
"$qbe" -t ie64 -O2 -fno-inline -mbranch-imm -o "$tmp.edge" test/ie64/loop-size-edge.ssa
for name in bigstride bigsigned midvar shortc smallvar; do
	if section "$tmp.edge" $name | rg -q "^\tbne r[0-9]+, r[0-9]+, "; then
		fail "$name turned a wrapping end offset into an end pointer"
	fi
done
for name in hugeconst; do
	section "$tmp.edge" $name | rg -q "^\tbne r[0-9]+, r[0-9]+, " || fail "$name has no end-pointer exit"
done
# Two steps of one pointer in a block must compile (they once looped forever).
run_timeout 20 "$qbe" -t ie64 -O2 -fno-inline -mbranch-imm -o "$tmp.steps" test/ie64/loop-sink-steps.ssa || fail "two steps of one pointer"

# The step of a pointer moves after its last use, but never into a call
# group or a blit pair.
run_timeout 20 "$qbe" -t ie64 -O2 -fno-inline -mbranch-imm -o "$tmp.call" test/ie64/loop-sink-call.ssa || fail "step sunk into a call group"
run_timeout 20 "$qbe" -t ie64 -O2 -fno-inline -mbranch-imm -o "$tmp.blit" test/ie64/loop-sink-blit.ssa || fail "step sunk between blit0 and blit1"
# A variable bound with a stride above 1 keeps the counter: its scaled end
# offset could wrap.
for name in wrap8 wrap2; do
	if section "$tmp.call" $name | rg -q "^\tbne r[0-9]+, r[0-9]+, "; then
		fail "$name took an end pointer for a variable bound"
	fi
done

# A step does not sink below the exit test that reads the old pointer: the
# test keeps its fused branch and no copy of the pointer is traded for a
# materialised boolean.
"$qbe" -t ie64 -O2 -fno-inline -mbranch-imm -o "$tmp.cmp" test/ie64/loop-sink-cmp.ssa
for name in oldcmp oldcmp2 oldcmp3 newcmp; do
	if section "$tmp.cmp" $name | rg -q "Lcmp"; then
		fail "$name materialises its exit test"
	fi
done

# A compare of the loaded byte allows the step to sink after the store.
"$qbe" -t ie64 -O2 -fno-inline -mbranch-imm -o "$tmp.loadcmp" test/ie64-loop-sink-load.ssa
section "$tmp.loadcmp" scan | awk '
	{
		sub(/;.*/, "")
		gsub(/^[[:space:]]+|[[:space:]]+$/, "")
		while (match($0, /^[^[:space:]:]+:/)) {
			# Consecutive labels name the same block.
			if (seen_insn) {
				for (label in labels)
					delete labels[label]
				seen_insn = 0
			}
			labels[substr($0, 1, RLENGTH - 1)] = 1
			byte = addr = ""
			stored = stepped = 0
			sub(/^[^[:space:]:]+:[[:space:]]*/, "")
		}
	}
	/^\.|^$/ { next }
	{
		seen_insn = 1
		op = $1
		sub(/^[^[:space:]]+[[:space:]]*/, "")
		n = split($0, args, /[[:space:]]*,[[:space:]]*/)
		if (op == "load.b" && n == 2 && args[1] ~ /^r[0-9]+$/ &&
		    args[2] ~ /^\(r[0-9]+\)$/) {
			byte = args[1]
			addr = args[2]
			stored = stepped = 0
		} else if (op == "store.b" && n == 2 && byte != "" && args[2] == addr) {
			stored = 1
		} else if (op == "add.q" && n == 3 && stored && args[1] != byte &&
		    args[1] == args[2] && args[3] == "#1" && "(" args[1] ")" == addr) {
			stepped = 1
		} else if (op == "bne" && n == 3 && stepped && (args[3] in labels) &&
		    ((args[1] == byte && args[2] == "r0") ||
		     (args[1] == "r0" && args[2] == byte))) {
			ok = 1
			exit
		}
	}
	END { exit !ok }' || fail "scan lost its in-place pointer step or fused branch"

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
