.section .text,"ax"
.global fill
.type fill,@function
.align 16
fill:
	sext.l r3, r2
	asr.q r4, r3, #63
	and.q r4, r3, r4
	sub.q r3, r3, r4
	lsl.q r3, r3, #2
	add.q r3, r1, r3
	moveq r5, #7
	beq r1, r3, .L3
.L2:
	store.l r5, (r1)
	add.q r1, r1, #4
	bne r1, r3, .L2
.L3:
	rts
.size fill,.-fill
.section .text,"ax"
.global zero
.type zero,@function
.align 16
zero:
	sext.l r3, r2
	asr.q r4, r3, #63
	and.q r4, r3, r4
	sub.q r3, r3, r4
	add.q r3, r1, r3
	moveq r5, #0
	beq r1, r3, .L7
.L6:
	store.b r5, (r1)
	add.q r1, r1, #1
	bne r1, r3, .L6
.L7:
	rts
.size zero,.-zero
.section .text,"ax"
.global cpy
.type cpy,@function
.align 16
cpy:
	sext.l r4, r3
	asr.q r5, r4, #63
	and.q r5, r4, r5
	sub.q r4, r4, r5
	lsl.q r4, r4, #2
	add.q r4, r2, r4
	beq r2, r4, .L11
.L10:
	load.l r5, (r2)
	store.l r5, (r1)
	add.q r2, r2, #4
	add.q r1, r1, #4
	bne r2, r4, .L10
.L11:
	rts
.size cpy,.-cpy
.section .text,"ax"
.global add
.type add,@function
.align 16
add:
	sext.l r5, r4
	asr.q r6, r5, #63
	and.q r6, r5, r6
	sub.q r5, r5, r6
	lsl.q r5, r5, #2
	add.q r5, r2, r5
	beq r2, r5, .L15
.L14:
	load.l r6, (r2)
	load.l r7, (r3)
	add.l r6, r6, r7
	store.l r6, (r1)
	add.q r2, r2, #4
	add.q r3, r3, #4
	add.q r1, r1, #4
	bne r2, r5, .L14
.L15:
	rts
.size add,.-add
.section .text,"ax"
.global idx
.type idx,@function
.align 16
idx:
	sext.l r4, r2
	moveq r3, #0
	bge r3, r4, .L20
.L19:
	store.l r3, (r1)
	add.q r3, r3, #1
	add.q r1, r1, #4
	blt r3, r4, .L19
.L20:
	rts
.size idx,.-idx
.section .text,"ax"
.global dot
.type dot,@function
.align 16
dot:
	sext.l r4, r3
	asr.q r5, r4, #63
	and.q r5, r4, r5
	sub.q r4, r4, r5
	lsl.q r4, r4, #2
	add.q r5, r1, r4
	moveq r4, #0
	beq r1, r5, .L25
.L24:
	load.l r6, (r1)
	load.l r7, (r2)
	mulu.l r6, r6, r7
	add.l r4, r6, r4
	add.q r1, r1, #4
	add.q r2, r2, #4
	bne r1, r5, .L24
.L25:
	sext.l r1, r4
	rts
.size dot,.-dot
.section .text,"ax"
.global dn
.type dn,@function
.align 16
dn:
	sext.l r3, r2
	moveq r6, #0
	ble r3, r0, .L29
.L28:
	sub.l r4, r3, #1
	sext.l r4, r4
	lsl.q r4, r4, #2
	add.q r5, r1, r4
	store.l r6, (r5)
	sub.q r3, r3, #1
	bgt r3, r0, .L28
.L29:
	rts
.size dn,.-dn
.section .text,"ax"
.global le
.type le,@function
.align 16
le:
	moveq r3, #0
	sext.l r4, r3
	sext.l r5, r2
	moveq r6, #1
	bgt r4, r5, .L34
.L33:
	sext.l r4, r3
	lsl.q r4, r4, #2
	add.q r5, r1, r4
	store.l r6, (r5)
	add.l r3, r3, #1
	sext.l r4, r3
	sext.l r5, r2
	ble r4, r5, .L33
.L34:
	rts
.size le,.-le
.section .text,"ax"
.global from1
.type from1,@function
.align 16
from1:
	sext.l r5, r2
	add.q r4, r1, #4
	moveq r3, #1
	bge r3, r5, .L39
.L38:
	sub.l r6, r3, #1
	sext.l r6, r6
	lsl.q r6, r6, #2
	add.q r6, r1, r6
	load.l r6, (r6)
	add.l r6, r6, #1
	store.l r6, (r4)
	add.q r3, r3, #1
	add.q r4, r4, #4
	blt r3, r5, .L38
.L39:
	rts
.size from1,.-from1
.section .text,"ax"
.global st2
.type st2,@function
.align 16
st2:
	moveq r3, #0
	sext.l r4, r3
	sext.l r5, r2
	moveq r6, #1
	bge r4, r5, .L44
.L43:
	sext.l r4, r3
	lsl.q r4, r4, #2
	add.q r5, r1, r4
	store.l r6, (r5)
	add.l r3, r3, #2
	sext.l r4, r3
	sext.l r5, r2
	blt r4, r5, .L43
.L44:
	rts
.size st2,.-st2
.section .text,"ax"
.global szt
.type szt,@function
.align 16
szt:
	moveq r3, #0
	moveq r5, #1
	bls r2, r3, .L49
.L48:
	store.l r5, (r1)
	add.q r3, r3, #1
	add.q r1, r1, #4
	bhi r2, r3, .L48
.L49:
	rts
.size szt,.-szt
.section .text,"ax"
.global wh
.type wh,@function
.align 16
wh:
	move.l r2, r2
	moveq r5, #5
	beq r2, r0, .L54
.L53:
	move.q r3, r1
	add.q r1, r1, #4
	store.l r5, (r3)
	sub.l r2, r2, #1
	bne r2, r0, .L53
.L54:
	rts
.size wh,.-wh
.section .text,"ax"
.global mat
.type mat,@function
.align 16
mat:
	sext.l r6, r3
	moveq r7, #0
	sext.l r4, r7
	sext.l r5, r2
	moveq r10, #0
	bge r4, r5, .L63
.L58:
	mulu.l r5, r3, r7
	moveq r4, #0
	bge r4, r6, .L62
.L61:
	add.l r8, r5, r4
	sext.l r8, r8
	lsl.q r8, r8, #2
	add.q r9, r1, r8
	store.l r10, (r9)
	add.q r4, r4, #1
	blt r4, r6, .L61
.L62:
	add.l r7, r7, #1
	sext.l r4, r7
	sext.l r5, r2
	blt r4, r5, .L58
.L63:
	rts
.size mat,.-mat
.section .text,"ax"
.global cnt4
.type cnt4,@function
.align 16
cnt4:
	add.q r3, r1, #256
	moveq r2, #0
	beq r1, r3, .L68
.L67:
	load.l r4, (r1)
	add.l r2, r4, r2
	add.q r1, r1, #4
	bne r1, r3, .L67
.L68:
	sext.l r1, r2
	rts
.size cnt4,.-cnt4
