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
	moveq r3, #0
	moveq r4, #0
	sext.l r5, r4
	sext.l r6, r2
	bgt r5, r6, .L19
.L18:
	add.l r4, r4, #1
	sext.l r5, r4
	lsl.q r5, r5, #2
	add.q r5, r1, r5
	load.l r5, (r5)
	sext.l r5, r5
	add.q r3, r5, r3
	sext.l r5, r4
	sext.l r6, r2
	ble r5, r6, .L18
.L19:
	move.q r1, r3
	rts
.size fs,.-fs
.section .text,"ax"
.global st
.type st,@function
.align 16
st:
	moveq r4, #2
	mulu.l r6, r4, r3
	moveq r4, #0
	moveq r5, #1
	sext.l r7, r4
	sext.l r8, r2
	moveq r9, #0
	bge r7, r8, .L24
.L23:
	sext.l r7, r5
	lsl.q r7, r7, #2
	add.q r8, r1, r7
	store.l r9, (r8)
	add.l r4, r4, #2
	add.l r5, r5, r6
	sext.l r7, r4
	sext.l r8, r2
	blt r7, r8, .L23
.L24:
	rts
.size st,.-st
