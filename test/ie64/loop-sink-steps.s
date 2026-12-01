.section .text,"ax"
.global twosteps
.type twosteps,@function
.align 16
twosteps:
	moveq r4, #0
	move.q r5, r1
	bge r4, r2, .L5
.L3:
	load.l r6, (r1)
	move.q r3, r1
	add.q r1, r1, #4
	add.q r3, r3, #8
	store.l r6, (r5)
	add.q r4, r4, #1
	move.q r5, r3
	blt r4, r2, .L3
.L5:
	moveq r1, #0
	rts
.size twosteps,.-twosteps
