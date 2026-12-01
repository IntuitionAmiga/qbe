.section .text,"ax"
.global storeresult
.type storeresult,@function
.align 16
storeresult:
	sext.l r4, r1
	sext.l r5, r2
	bge r4, r5, .Lcmp0
	moveq r4, #1
	bra .Lcmpe0
.Lcmp0:
	moveq r4, #0
.Lcmpe0:
	store.b r4, (r3)
	bne r4, r0, .L2
.L1:
	moveq r1, #0
	rts
.L2:
	moveq r1, #1
	rts
.size storeresult,.-storeresult
.section .text,"ax"
.global liveout
.type liveout,@function
.align 16
liveout:
	sext.l r4, r1
	sext.l r5, r2
	bge r4, r5, .Lcmp1
	moveq r4, #1
	bra .Lcmpe1
.Lcmp1:
	moveq r4, #0
.Lcmpe1:
	bne r4, r0, .L5
.L4:
	moveq r1, #7
	rts
.L5:
	load.l r5, (r3)
	add.l r1, r4, r5
	sext.l r1, r1
	rts
.size liveout,.-liveout
.section .text,"ax"
.global phiout
.type phiout,@function
.align 16
phiout:
	sext.l r4, r1
	sext.l r5, r2
	moveq r1, #0
	bge r4, r5, .Lcmp2
	moveq r1, #1
.Lcmp2:
	bne r1, r0, .L8
.L7:
	moveq r1, #9
	bra .L9
.L8:
	move.l r30, #lo32(slot+0)
	movt r30, #hi32(slot+0)
	store.q r3, (r30)
.L9:
	rts
.size phiout,.-phiout
.section .text,"ax"
.global phifalse
.type phifalse,@function
.align 16
phifalse:
	sext.l r4, r1
	sext.l r5, r2
	moveq r1, #0
	bge r4, r5, .Lcmp3
	moveq r1, #1
.Lcmp3:
	beq r1, r0, .L13
.L11:
	move.l r30, #lo32(slot+0)
	movt r30, #hi32(slot+0)
	store.q r3, (r30)
	moveq r1, #9
.L13:
	rts
.size phifalse,.-phifalse
.section .text,"ax"
.global loopfalse
.type loopfalse,@function
.align 16
loopfalse:
	sext.l r4, r1
	sext.l r5, r2
	moveq r6, #0
	bge r4, r5, .Lcmp4
	moveq r6, #1
.Lcmp4:
	bne r6, r0, .L18
.L15:
	moveq r4, #0
.L16:
	load.l r5, (r3)
	add.l r4, r4, r5
	sext.l r5, r4
	sext.l r7, r2
	blt r5, r7, .L16
.L17:
	add.l r1, r6, r4
	sext.l r1, r1
	rts
.L18:
	moveq r1, #7
	rts
.size loopfalse,.-loopfalse
.section .bss,"aw"
.local slot
.type slot,@object
.align 8
slot:
	ds.b 8
.size slot,8
