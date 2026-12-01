.section .text,"ax"
.global sfill
.type sfill,@function
.align 16
sfill:
	moveq r3, #0
	moveq r5, #7
	bls r2, r3, .L4
.L3:
	store.l r5, (r1)
	add.q r3, r3, #1
	add.q r1, r1, #4
	bhi r2, r3, .L3
.L4:
	rts
.size sfill,.-sfill
.section .text,"ax"
.global scpy
.type scpy,@function
.align 16
scpy:
	moveq r4, #0
	bls r3, r4, .L9
.L8:
	lsl.q r6, r4, #2
	add.q r5, r2, r6
	load.l r5, (r5)
	add.q r6, r1, r6
	store.l r5, (r6)
	add.q r4, r4, #1
	bhi r3, r4, .L8
.L9:
	rts
.size scpy,.-scpy
.section .text,"ax"
.global sadd
.type sadd,@function
.align 16
sadd:
	moveq r5, #0
	bls r4, r5, .L14
.L13:
	lsl.q r7, r5, #2
	add.q r6, r2, r7
	load.l r6, (r6)
	add.q r8, r3, r7
	load.l r8, (r8)
	add.l r6, r6, r8
	add.q r7, r1, r7
	store.l r6, (r7)
	add.q r5, r5, #1
	bhi r4, r5, .L13
.L14:
	rts
.size sadd,.-sadd
.section .text,"ax"
.global lcpy
.type lcpy,@function
.align 16
lcpy:
	moveq r4, #0
	bge r4, r3, .L19
.L18:
	lsl.q r6, r4, #3
	add.q r5, r2, r6
	load.q r5, (r5)
	add.q r6, r1, r6
	store.q r5, (r6)
	add.q r4, r4, #1
	blt r4, r3, .L18
.L19:
	rts
.size lcpy,.-lcpy
.section .text,"ax"
.global bzero8
.type bzero8,@function
.align 16
bzero8:
	add.q r3, r1, r2
	moveq r5, #0
	beq r1, r3, .L23
.L22:
	store.b r5, (r1)
	add.q r1, r1, #1
	bne r1, r3, .L22
.L23:
	rts
.size bzero8,.-bzero8
.section .text,"ax"
.global after
.type after,@function
.align 16
after:
	move.q r3, r1
	moveq r1, #0
	moveq r5, #3
	bls r2, r1, .L28
.L27:
	store.l r5, (r3)
	add.q r1, r1, #1
	add.q r3, r3, #4
	bhi r2, r1, .L27
.L28:
	rts
.size after,.-after
.section .text,"ax"
.global uses
.type uses,@function
.align 16
uses:
	moveq r3, #0
	bls r2, r3, .L33
.L32:
	store.l r3, (r1)
	add.q r3, r3, #1
	add.q r1, r1, #4
	bhi r2, r3, .L32
.L33:
	move.q r1, r2
	rts
.size uses,.-uses
.section .text,"ax"
.global pinc
.type pinc,@function
.align 16
pinc:
	beq r4, r0, .L37
.L36:
	load.l r5, (r2)
	add.q r2, r2, #4
	load.l r6, (r3)
	add.q r3, r3, #4
	add.l r5, r5, r6
	store.l r5, (r1)
	add.q r1, r1, #4
	sub.q r4, r4, #1
	bne r4, r0, .L36
.L37:
	rts
.size pinc,.-pinc
.section .text,"ax"
.global pcpy
.type pcpy,@function
.align 16
pcpy:
	beq r3, r0, .L41
.L40:
	load.l r4, (r2)
	add.q r2, r2, #4
	store.l r4, (r1)
	add.q r1, r1, #4
	sub.q r3, r3, #1
	bne r3, r0, .L40
.L41:
	rts
.size pcpy,.-pcpy
.section .text,"ax"
.global pcpyi
.type pcpyi,@function
.align 16
pcpyi:
	sext.l r5, r3
	moveq r4, #0
	bge r4, r5, .L46
.L45:
	load.l r6, (r2)
	add.q r2, r2, #4
	store.l r6, (r1)
	add.q r1, r1, #4
	add.q r4, r4, #1
	blt r4, r5, .L45
.L46:
	rts
.size pcpyi,.-pcpyi
