.section .text,"ax"
.global oldcmp
.type oldcmp,@function
.align 16
oldcmp:
	moveq r4, #1
.L1:
	store.l r4, (r1)
	move.q r3, r1
	add.q r1, r1, #4
	bne r2, r3, .L1
.L2:
	rts
.size oldcmp,.-oldcmp
.section .text,"ax"
.global oldcmp2
.type oldcmp2,@function
.align 16
oldcmp2:
	moveq r4, #2
	bls r2, r1, .L6
.L5:
	add.q r1, r1, #4
	store.l r4, (r1)
	bhi r2, r1, .L5
.L6:
	rts
.size oldcmp2,.-oldcmp2
.section .text,"ax"
.global oldcmp3
.type oldcmp3,@function
.align 16
oldcmp3:
.L8:
	load.l r4, (r2)
	store.l r4, (r1)
	add.q r2, r2, #4
	move.q r4, r1
	add.q r1, r1, #4
	bne r3, r4, .L8
.L9:
	rts
.size oldcmp3,.-oldcmp3
.section .text,"ax"
.global newcmp
.type newcmp,@function
.align 16
newcmp:
	moveq r4, #3
	beq r2, r1, .L13
.L12:
	store.l r4, (r1)
	add.q r1, r1, #4
	bne r2, r1, .L12
.L13:
	rts
.size newcmp,.-newcmp
