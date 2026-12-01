.section .text,"ax"
.global twosteps
.type twosteps,@function
.align 16
twosteps:
	moveq r4, #0
	bls r3, r4, .L4
.L3:
	load.l r5, (r2)
	store.l r5, (r1)
	add.q r1, r1, #4
	add.q r2, r2, #8
	add.q r4, r4, #1
	bhi r3, r4, .L3
.L4:
	rts
.size twosteps,.-twosteps
.section .text,"ax"
.global steps2
.type steps2,@function
.align 16
steps2:
	move.q r3, r1
	ble r2, r0, .L9
.L8:
	store.q r1, (r3)
	add.q r1, r1, #8
	add.q r3, r3, #16
	sub.q r2, r2, #1
	bgt r2, r0, .L8
.L9:
	rts
.size steps2,.-steps2
.section .text,"ax"
.global bigstride
.type bigstride,@function
.align 16
bigstride:
	moveq r2, #0
	move.l r3, #0x00000000
	movt r3, #0x00000001
	moveq r5, #1
	move.l r4, #0x00000000
	movt r4, #0x00000001
	bls r3, r2, .L14
.L13:
	store.b r5, (r1)
	add.q r2, r2, #1
	add.q r1, r1, r4
	bhi r4, r2, .L13
.L14:
	rts
.size bigstride,.-bigstride
.section .text,"ax"
.global bigsigned
.type bigsigned,@function
.align 16
bigsigned:
	moveq r2, #0
	move.l r3, #0x00000000
	movt r3, #0x40000000
	moveq r4, #1
	move.l r5, #0x00000000
	movt r5, #0x40000000
	bge r2, r3, .L19
.L18:
	store.b r4, (r1)
	add.q r2, r2, #1
	add.q r1, r1, #1048576
	blt r2, r5, .L18
.L19:
	rts
.size bigsigned,.-bigsigned
.section .text,"ax"
.global hugeconst
.type hugeconst,@function
.align 16
hugeconst:
	move.l r2, #0x00000000
	movt r2, #0x40000000
	add.q r2, r1, r2
	moveq r4, #1
	beq r1, r2, .L23
.L22:
	store.b r4, (r1)
	add.q r1, r1, #1
	bne r1, r2, .L22
.L23:
	rts
.size hugeconst,.-hugeconst
.section .text,"ax"
.global midvar
.type midvar,@function
.align 16
midvar:
	moveq r3, #0
	moveq r5, #1
	bls r2, r3, .L28
.L27:
	store.b r5, (r1)
	add.q r3, r3, #1
	add.q r1, r1, #1048576
	bhi r2, r3, .L27
.L28:
	rts
.size midvar,.-midvar
.section .text,"ax"
.global smallvar
.type smallvar,@function
.align 16
smallvar:
	moveq r3, #0
	moveq r5, #1
	bls r2, r3, .L33
.L32:
	store.l r5, (r1)
	add.q r3, r3, #1
	add.q r1, r1, #4
	bhi r2, r3, .L32
.L33:
	rts
.size smallvar,.-smallvar
.section .text,"ax"
.global shortc
.type shortc,@function
.align 16
shortc:
	moveq r2, #0
	move.l r3, #0x00000000
	movt r3, #0x40000000
	moveq r4, #1
	move.l r5, #0x00000000
	movt r5, #0x40000000
	bge r2, r3, .L38
.L37:
	store.w r4, (r1)
	add.q r2, r2, #1
	add.q r1, r1, #2
	blt r2, r5, .L37
.L38:
	rts
.size shortc,.-shortc
