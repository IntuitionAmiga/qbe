.section .text,"ax"
.global callarg
.type callarg,@function
.align 16
callarg:
	sub.q r31, r31, #24
	store.q r18, 0(r31)
	store.q r19, 8(r31)
	move.l r2, r2
	beq r2, r0, .L3
.L2:
	add.q r18, r1, #4
	sub.l r2, r2, #1
	move.l r19, r2
	sext.l r2, r2
	move.l r30, #lo32(fp+0)
	movt r30, #hi32(fp+0)
	load.q r3, (r30)
	jsr (r3)
	move.l r2, r19
	move.q r1, r18
	bne r2, r0, .L2
.L3:
	load.q r18, 0(r31)
	load.q r19, 8(r31)
	add.q r31, r31, #24
	rts
.size callarg,.-callarg
.section .text,"ax"
.global callret
.type callret,@function
.align 16
callret:
	sub.q r31, r31, #24
	store.q r18, 0(r31)
	store.q r19, 8(r31)
	store.q r20, 16(r31)
	moveq r18, #0
	beq r2, r0, .L8
.L7:
	add.q r19, r1, #1
	move.q r20, r2
	move.l r30, #lo32(fq+0)
	movt r30, #hi32(fq+0)
	load.q r2, (r30)
	jsr (r2)
	move.q r2, r20
	move.q r3, r1
	move.q r1, r19
	add.q r18, r3, r18
	sub.q r2, r2, #1
	bne r2, r0, .L7
.L8:
	move.q r1, r18
	load.q r18, 0(r31)
	load.q r19, 8(r31)
	load.q r20, 16(r31)
	add.q r31, r31, #24
	rts
.size callret,.-callret
.section .text,"ax"
.global wrap8
.type wrap8,@function
.align 16
wrap8:
	sub.q r31, r31, #24
	store.q r18, 0(r31)
	store.q r19, 8(r31)
	store.q r20, 16(r31)
	moveq r18, #0
	move.q r20, r2
	bls r2, r18, .L13
.L12:
	move.q r19, r1
	moveq r1, #7
	store.q r1, (r19)
	jsr hook
	move.q r2, r20
	move.q r1, r19
	add.q r18, r18, #1
	add.q r1, r1, #8
	move.q r20, r2
	bhi r2, r18, .L12
.L13:
	load.q r18, 0(r31)
	load.q r19, 8(r31)
	load.q r20, 16(r31)
	add.q r31, r31, #24
	rts
.size wrap8,.-wrap8
.section .text,"ax"
.global wrap2
.type wrap2,@function
.align 16
wrap2:
	sub.q r31, r31, #24
	store.q r18, 0(r31)
	store.q r19, 8(r31)
	store.q r20, 16(r31)
	moveq r18, #0
	move.q r20, r2
	bge r18, r2, .L18
.L17:
	move.q r19, r1
	moveq r1, #7
	store.w r1, (r19)
	jsr hook
	move.q r2, r20
	move.q r1, r19
	add.q r18, r18, #1
	add.q r1, r1, #2
	move.q r20, r2
	blt r18, r2, .L17
.L18:
	load.q r18, 0(r31)
	load.q r19, 8(r31)
	load.q r20, 16(r31)
	add.q r31, r31, #24
	rts
.size wrap2,.-wrap2
.section .bss,"aw"
.global fp
.type fp,@object
.align 8
fp:
	ds.b 8
.size fp,8
.section .bss,"aw"
.global fq
.type fq,@object
.align 8
fq:
	ds.b 8
.size fq,8
