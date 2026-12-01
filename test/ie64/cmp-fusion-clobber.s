.section .text,"ax"
.global aftercall
.type aftercall,@function
.align 16
aftercall:
	sub.q r31, r31, #8
	store.q r18, 0(r31)
	sext.l r1, r1
	sext.l r2, r2
	moveq r18, #0
	bge r1, r2, .Lcmp0
	moveq r18, #1
.Lcmp0:
	jsr sink
	bne r18, r0, .L2
.L1:
	moveq r1, #0
	load.q r18, 0(r31)
	add.q r31, r31, #8
	rts
.L2:
	moveq r1, #1
	load.q r18, 0(r31)
	add.q r31, r31, #8
	rts
.size aftercall,.-aftercall
.section .text,"ax"
.global afterdef
.type afterdef,@function
.align 16
afterdef:
	sext.l r4, r1
	sext.l r5, r2
	bge r4, r5, .Lcmp1
	moveq r4, #1
	bra .Lcmpe1
.Lcmp1:
	moveq r4, #0
.Lcmpe1:
	add.q r5, r3, #8
	move.l r30, #lo32(slot+0)
	movt r30, #hi32(slot+0)
	store.q r5, (r30)
	bne r4, r0, .L5
.L4:
	moveq r1, #0
	rts
.L5:
	moveq r1, #1
	rts
.size afterdef,.-afterdef
.section .text,"ax"
.global stillfused
.type stillfused,@function
.align 16
stillfused:
	sext.l r4, r1
	sext.l r5, r2
	move.l r30, #lo32(slot+0)
	movt r30, #hi32(slot+0)
	store.q r3, (r30)
	blt r4, r5, .L8
.L7:
	moveq r1, #0
	rts
.L8:
	moveq r1, #1
	rts
.size stillfused,.-stillfused
.section .bss,"aw"
.local slot
.type slot,@object
.align 8
slot:
	ds.b 8
.size slot,8
