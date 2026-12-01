.section .text,"ax"
.global union_unknown
.type union_unknown,@function
.align 16
union_unknown:
	move.l r7, r3
	move.l r4, #0x00000000
	movt r4, #0x00000001
	store.q r4, (r1)
	moveq r4, #0
	moveq r6, #0
	move.l r5, #0x00000000
	movt r5, #0x00000001
	move.l r9, #0x00000000
	movt r9, #0x00000001
	bls r7, r6, .L4
.L3:
	add.q r5, r5, r9
	store.q r5, (r1)
	load.l r8, 4(r2)
	add.l r4, r4, r8
	add.l r6, r6, #1
	bhi r7, r6, .L3
.L4:
	sext.l r1, r4
	rts
.size union_unknown,.-union_unknown
.section .text,"ax"
.global union_overlap
.type union_overlap,@function
.align 16
union_overlap:
	move.l r5, r2
	move.l r3, #0x00000000
	movt r3, #0x00000001
	store.q r3, (r1)
	moveq r3, #0
	move.l r4, #0x00000000
	movt r4, #0x00000001
	move.l r7, #0x00000000
	movt r7, #0x00000001
	bls r5, r3, .L9
.L8:
	add.q r6, r4, r7
	store.q r6, (r1)
	store.l r3, 4(r1)
	move.l r4, r3
	add.l r3, r3, #1
	lsl.q r4, r4, #32
	and.q r6, r6, #4294967295
	or.q r4, r4, r6
	bhi r5, r3, .L8
.L9:
	rts
.size union_overlap,.-union_overlap
.section .text,"ax"
.global disjoint
.type disjoint,@function
.align 16
disjoint:
	move.l r6, r2
	move.l r3, #0x00000000
	movt r3, #0x00000001
	store.q r3, (r1)
	moveq r3, #0
	moveq r5, #0
	move.l r4, #0x00000000
	movt r4, #0x00000001
	move.l r7, #0x00000000
	movt r7, #0x00000001
	move.l r9, #0x00000000
	movt r9, #0x00000001
	bls r6, r5, .L15
.L13:
	add.q r4, r4, r9
	load.l r7, 8(r1)
	add.l r3, r3, r7
	add.l r5, r5, #1
	move.q r7, r4
	bhi r6, r5, .L13
.L15:
	store.q r7, (r1)
	sext.l r1, r3
	rts
.size disjoint,.-disjoint
