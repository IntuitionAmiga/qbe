.section .text,"ax"
.global f
.type f,@function
.align 16
f:
	move.l r3, r1
	moveq r4, #46
	bne r3, r4, .Lcmp0
	moveq r3, #1
	bra .Lcmpe0
.Lcmp0:
	moveq r3, #0
.Lcmpe0:
	bne r2, r0, .L2
.L1:
	bne r3, r0, .L3
	bra .L4
.L2:
	bne r3, r0, .L4
.L3:
	moveq r1, #2
	rts
.L4:
	moveq r1, #1
	rts
.size f,.-f
.section .text,"ax"
.global g
.type g,@function
.align 16
g:
	move.l r4, r1
	moveq r5, #46
	bne r4, r5, .Lcmp1
	moveq r4, #1
	bra .Lcmpe1
.Lcmp1:
	moveq r4, #0
.Lcmpe1:
	bne r2, r0, .L7
.L6:
	store.l r4, (r3)
	bne r4, r0, .L8
	bra .L9
.L7:
	bne r4, r0, .L9
.L8:
	moveq r1, #2
	rts
.L9:
	moveq r1, #1
	rts
.size g,.-g
