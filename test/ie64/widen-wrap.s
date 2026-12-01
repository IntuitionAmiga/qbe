.section .text,"ax"
.global f
.type f,@function
.align 16
f:
	sext.l r3, r1
	moveq r1, #0
	moveq r2, #0
	bge r2, r3, .L4
.L3:
	add.l r4, r2, #2147483647
	sext.l r4, r4
	add.q r1, r4, r1
	add.q r2, r2, #1
	blt r2, r3, .L3
.L4:
	rts
.size f,.-f
.section .text,"ax"
.global g
.type g,@function
.align 16
g:
	sext.l r3, r1
	moveq r1, #0
	moveq r2, #0
	bge r2, r3, .L9
.L8:
	mulu.l r4, r2, #2654435761
	sext.l r4, r4
	add.q r1, r4, r1
	add.q r2, r2, #1
	blt r2, r3, .L8
.L9:
	rts
.size g,.-g
.section .text,"ax"
.global h
.type h,@function
.align 16
h:
	sext.l r3, r1
	moveq r1, #0
	moveq r2, #0
	bge r2, r3, .L14
.L13:
	sub.l r4, r2, #1
	sext.l r4, r4
	add.q r1, r4, r1
	add.q r2, r2, #1
	blt r2, r3, .L13
.L14:
	rts
.size h,.-h
.section .text,"ax"
.global fs
.type fs,@function
.align 16
fs:
	sext.l r5, r2
	moveq r3, #0
	moveq r4, #0
	bgt r4, r5, .L19
.L18:
	add.q r4, r4, #1
	lsl.q r6, r4, #2
	add.q r6, r1, r6
	load.l r6, (r6)
	sext.l r6, r6
	add.q r3, r6, r3
	ble r4, r5, .L18
.L19:
	move.q r1, r3
	rts
.size fs,.-fs
.section .text,"ax"
.global st
.type st,@function
.align 16
st:
	lsl.l r6, r3, #1
	sext.l r7, r2
	moveq r5, #0
	moveq r4, #1
	moveq r10, #0
	bge r5, r7, .L24
.L23:
	sext.l r8, r4
	lsl.q r8, r8, #2
	add.q r9, r1, r8
	store.l r10, (r9)
	add.l r4, r4, r6
	add.q r5, r5, #2
	blt r5, r7, .L23
.L24:
	rts
.size st,.-st
