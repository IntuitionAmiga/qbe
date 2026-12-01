.section .text,"ax"
.global min1
.type min1,@function
.align 16
min1:
	sext.l r3, r1
	sext.l r4, r2
	moveq r1, #0
	bge r3, r4, .L4
.L3:
	add.l r5, r3, #1296
	sext.l r5, r5
	add.q r1, r5, r1
	add.q r3, r3, #1
	blt r3, r4, .L3
.L4:
	rts
.size min1,.-min1
.section .text,"ax"
.global min1g
.type min1g,@function
.align 16
min1g:
	sext.l r3, r1
	sext.l r4, r2
	moveq r1, #0
	bge r3, r4, .L9
.L8:
	sub.l r5, r3, #1073741176
	sext.l r5, r5
	add.q r1, r5, r1
	add.q r3, r3, #1
	blt r3, r4, .L8
.L9:
	rts
.size min1g,.-min1g
.section .text,"ax"
.global min2a
.type min2a,@function
.align 16
min2a:
	sext.l r3, r1
	sext.l r4, r2
	moveq r1, #0
	bge r3, r4, .L14
.L13:
	sub.l r5, r3, #4
	sext.l r5, r5
	add.q r1, r5, r1
	add.q r3, r3, #1
	blt r3, r4, .L13
.L14:
	rts
.size min2a,.-min2a
.section .text,"ax"
.global min2b
.type min2b,@function
.align 16
min2b:
	sext.l r3, r1
	sext.l r4, r2
	moveq r1, #0
	bge r3, r4, .L19
.L18:
	add.l r5, r3, #8
	sext.l r5, r5
	add.q r1, r5, r1
	add.q r3, r3, #1
	blt r3, r4, .L18
.L19:
	rts
.size min2b,.-min2b
.section .text,"ax"
.global min4
.type min4,@function
.align 16
min4:
	move.l r3, r1
	moveq r1, #0
	sext.l r4, r3
	sext.l r5, r2
	ble r4, r5, .L24
.L23:
	sub.l r4, r3, #5
	and.l r4, r4, #255
	add.q r1, r4, r1
	sub.l r3, r3, #6
	sext.l r4, r3
	sext.l r5, r2
	bgt r4, r5, .L23
.L24:
	rts
.size min4,.-min4
