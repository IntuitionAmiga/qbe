.section .text,"ax"
.global g
.type g,@function
.align 16
g:
	beq r3, r0, .L3
.L2:
	move.q r4, r1
	add.q r1, r1, #12
	move.q r5, r2
	add.q r2, r2, #12
	load.l r6, (r4)
	store.l r6, (r5)
	load.q r4, 4(r4)
	store.q r4, 4(r5)
	sub.l r3, r3, #1
	bne r3, r0, .L2
.L3:
	rts
.size g,.-g
