.section .text,"ax"
.global pointer_dot
.type pointer_dot,@function
.align 16
pointer_dot:
	move.l r4, r3
	lsl.q r4, r4, #1
	add.q r5, r1, r4
	move.q r4, r1
	moveq r1, #0
	beq r4, r5, .L4
.L3:
	load.w r6, (r4)
	sext.w r6, r6
	load.w r7, (r2)
	sext.w r7, r7
	mulu.q r6, r6, r7
	add.q r1, r1, r6
	add.q r4, r4, #2
	add.q r2, r2, #2
	bne r4, r5, .L3
.L4:
	rts
.size pointer_dot,.-pointer_dot
.section .text,"ax"
.global pointer_bytes
.type pointer_bytes,@function
.align 16
pointer_bytes:
	move.l r3, r2
	add.q r4, r1, r3
	move.q r3, r1
	moveq r1, #0
	beq r3, r4, .L9
.L8:
	load.b r5, (r3)
	add.l r1, r1, r5
	add.q r3, r3, #1
	bne r3, r4, .L8
.L9:
	sext.l r1, r1
	rts
.size pointer_bytes,.-pointer_bytes
