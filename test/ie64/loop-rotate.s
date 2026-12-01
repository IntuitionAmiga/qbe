.section .text,"ax"
.global sum
.type sum,@function
.align 16
sum:
	sext.l r3, r2
	asr.q r4, r3, #63
	and.q r4, r3, r4
	sub.q r3, r3, r4
	lsl.q r3, r3, #2
	add.q r4, r1, r3
	move.q r3, r1
	moveq r1, #0
	beq r3, r4, .L4
.L3:
	load.l r5, (r3)
	add.l r1, r1, r5
	add.q r3, r3, #4
	bne r3, r4, .L3
.L4:
	sext.l r1, r1
	rts
.size sum,.-sum
