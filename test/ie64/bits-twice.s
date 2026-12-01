.section .text,"ax"
.global word
.type word,@function
.align 16
word:
	neg.l r3, r2
	or.l r3, r2, r3
	asr.l r3, r3, #31
	and.l r4, r3, #137
	and.q r3, r1, #0xff
	asr.l r3, r3, #1
	eor.l r1, r3, r4
	rts
.size word,.-word
.section .text,"ax"
.global long_bits
.type long_bits,@function
.align 16
long_bits:
	neg.l r3, r2
	or.l r3, r2, r3
	asr.l r3, r3, #31
	sext.l r3, r3
	move.l r4, #0x00000009
	movt r4, #0x80000000
	and.q r4, r3, r4
	lsr.q r3, r1, #1
	eor.q r1, r3, r4
	rts
.size long_bits,.-long_bits
.section .text,"ax"
.global overlap
.type overlap,@function
.align 16
overlap:
	beq r2, r0, .L6
.L5:
	eor.l r1, r1, #18
.L6:
	move.l r3, r1
	lsr.l r1, r3, #1
	beq r2, r0, .L8
.L7:
	or.l r1, r1, #128
.L8:
	rts
.size overlap,.-overlap
.section .text,"ax"
.global escape
.type escape,@function
.align 16
escape:
	beq r2, r0, .L11
.L10:
	eor.l r1, r1, #18
.L11:
	and.q r4, r1, #0xff
	lsr.l r1, r4, #1
	bne r2, r0, .L13
.L12:
	move.l r4, r1
	bra .L14
.L13:
	move.l r4, r1
	or.l r1, r1, #128
.L14:
	store.l r4, (r3)
	rts
.size escape,.-escape
