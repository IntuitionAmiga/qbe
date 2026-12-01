.section .text,"ax"
.global sel
.type sel,@function
.align 16
sel:
	sext.l r3, r2
	moveq r4, #3
	ble r3, r4, .L2
.L1:
	move.l r1, r2
.L2:
	sext.l r1, r1
	rts
.size sel,.-sel
.section .text,"ax"
.global pick
.type pick,@function
.align 16
pick:
	ble r2, r3, .L5
.L4:
	move.q r1, r2
.L5:
	rts
.size pick,.-pick
.section .text,"ax"
.global two
.type two,@function
.align 16
two:
	sext.l r4, r1
	sext.l r5, r3
	blt r4, r5, .L8
.L7:
	move.l r1, r2
.L8:
	add.l r4, r2, r1
	sext.l r1, r4
	rts
.size two,.-two
