.section .text,"ax"
.global acc
.type acc,@function
.align 16
acc:
	move.l r11, r4
	lsl.q r5, r11, #1
	add.q r9, r2, r5
	moveq r10, #0
	moveq r14, #0
	bls r11, r10, .L8
.L3:
	lsl.q r5, r10, #2
	add.q r8, r1, r5
	store.l r14, (r8)
	moveq r7, #0
	move.q r5, r2
	move.q r6, r3
	beq r5, r9, .L7
.L6:
	load.w r12, (r5)
	sext.w r12, r12
	load.w r13, (r6)
	sext.w r13, r13
	mulu.l r12, r12, r13
	add.l r7, r12, r7
	store.l r7, (r8)
	add.q r5, r5, #2
	add.q r6, r6, #2
	bne r5, r9, .L6
.L7:
	add.l r10, r10, #1
	bhi r11, r10, .L3
.L8:
	rts
.size acc,.-acc
.section .text,"ax"
.global global
.type global,@function
.align 16
global:
	move.l r3, r1
	move.l r30, #lo32(total+0)
	movt r30, #hi32(total+0)
	load.q r2, (r30)
	moveq r1, #0
	bls r3, r1, .L13
.L12:
	move.q r4, r2
	add.q r2, r1, r4
	add.l r1, r1, #1
	bhi r3, r1, .L12
.L13:
	move.l r30, #lo32(total+0)
	movt r30, #hi32(total+0)
	store.q r2, (r30)
	moveq r1, #0
	rts
.size global,.-global
.section .text,"ax"
.global exitjoin
.type exitjoin,@function
.align 16
exitjoin:
	move.l r5, r2
	beq r3, r0, .L21
.L15:
	moveq r3, #1
	store.l r3, 8(r1)
	moveq r4, #0
	moveq r3, #1
	moveq r6, #1
	bls r5, r4, .L20
.L18:
	load.w r6, (r1)
	sext.w r6, r6
	add.l r3, r6, r3
	add.l r4, r4, #1
	move.l r6, r3
	bhi r5, r4, .L18
.L20:
	store.l r6, 8(r1)
.L21:
	load.l r1, 8(r1)
	sext.l r1, r1
	rts
.size exitjoin,.-exitjoin
