.section .text,"ax"
.global first
.type first,@function
.align 16
first:
	moveq r3, #0
	bge r3, r2, .L4
.L3:
	load.l r4, (r1)
	store.l r4, (r1)
	add.q r1, r1, #4
	add.q r3, r3, #1
	blt r3, r2, .L3
.L4:
	moveq r1, #0
	rts
.size first,.-first
