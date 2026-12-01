.section .text,"ax"
.global half_span
.type half_span,@function
.align 16
half_span:
	lsr.q r5, r2, #1
	lsl.q r3, r5, #3
	add.q r4, r1, r3
	moveq r3, #0
	bls r5, r3, .L4
.L3:
	load.l r6, (r4)
	store.l r6, 4(r4)
	add.q r3, r3, #1
	add.q r4, r4, #8
	bhi r5, r3, .L3
.L4:
	rts
.size half_span,.-half_span
.section .text,"ax"
.global word_half
.type word_half,@function
.align 16
word_half:
	move.l r1, r1
	lsr.l r1, r1, #31
	rts
.size word_half,.-word_half
.section .text,"ax"
.global long_half
.type long_half,@function
.align 16
long_half:
	lsr.q r1, r1, #63
	rts
.size long_half,.-long_half
