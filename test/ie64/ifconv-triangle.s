.section .text,"ax"
.global inc
.type inc,@function
.align 16
inc:
	bge r1, r2, .L2
.L1:
	add.q r1, r1, #1
.L2:
	rts
.size inc,.-inc
.section .text,"ax"
.global mn
.type mn,@function
.align 16
mn:
	bge r2, r1, .L5
.L4:
	move.q r1, r2
.L5:
	rts
.size mn,.-mn
.section .text,"ax"
.global sh
.type sh,@function
.align 16
sh:
	bne r2, r0, .L8
.L7:
	lsl.q r1, r1, #3
.L8:
	rts
.size sh,.-sh
.section .text,"ax"
.global ab
.type ab,@function
.align 16
ab:
	bge r1, r0, .L11
.L10:
	neg.q r1, r1
.L11:
	rts
.size ab,.-ab
.section .text,"ax"
.global cl
.type cl,@function
.align 16
cl:
	ble r1, r2, .L14
.L13:
	move.q r1, r2
.L14:
	rts
.size cl,.-cl
.section .text,"ax"
.global sel
.type sel,@function
.align 16
sel:
	sext.l r3, r2
	moveq r4, #3
	ble r3, r4, .L17
.L16:
	move.l r1, r2
.L17:
	sext.l r1, r1
	rts
.size sel,.-sel
.section .text,"ax"
.global ul
.type ul,@function
.align 16
ul:
	bls r1, r2, .L20
.L19:
	move.q r1, r2
.L20:
	rts
.size ul,.-ul
.section .text,"ax"
.global two
.type two,@function
.align 16
two:
	bge r1, r2, .L23
.L22:
	add.q r1, r1, #1
	sub.q r2, r2, #1
.L23:
	add.q r1, r2, r1
	rts
.size two,.-two
