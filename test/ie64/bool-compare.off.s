.section .text,"ax"
.global phi
.type phi,@function
.align 16
phi:
	move.l r3, r1
	moveq r4, #9
	bls r3, r4, .Lcmp0
	moveq r3, #1
	bra .Lcmpe0
.Lcmp0:
	moveq r3, #0
.Lcmpe0:
	bne r2, r0, .L3
.L2:
	bne r3, r0, .L4
	bra .L5
.L3:
	bne r3, r0, .L5
.L4:
	moveq r1, #2
	rts
.L5:
	moveq r1, #1
	rts
.size phi,.-phi
.section .text,"ax"
.global ext
.type ext,@function
.align 16
ext:
	move.l r3, r1
	moveq r4, #46
	bne r3, r4, .Lcmp1
	moveq r3, #1
	bra .Lcmpe1
.Lcmp1:
	moveq r3, #0
.Lcmpe1:
	bne r2, r0, .L8
.L7:
	bne r3, r0, .L9
	bra .L10
.L8:
	bne r3, r0, .L10
.L9:
	moveq r1, #2
	rts
.L10:
	moveq r1, #1
	rts
.size ext,.-ext
.section .text,"ax"
.global ext64
.type ext64,@function
.align 16
ext64:
	move.l r3, r1
	moveq r4, #46
	beq r3, r4, .Lcmp2
	moveq r3, #1
	bra .Lcmpe2
.Lcmp2:
	moveq r3, #0
.Lcmpe2:
	bne r2, r0, .L13
.L12:
	bne r3, r0, .L14
	bra .L15
.L13:
	bne r3, r0, .L15
.L14:
	moveq r1, #2
	rts
.L15:
	moveq r1, #1
	rts
.size ext64,.-ext64
.section .text,"ax"
.global ext64value
.type ext64value,@function
.align 16
ext64value:
	move.l r3, r1
	moveq r4, #46
	beq r3, r4, .Lcmp3
	moveq r3, #1
	bra .Lcmpe3
.Lcmp3:
	moveq r3, #0
.Lcmpe3:
	move.q r1, r3
	bne r2, r0, .L18
.L17:
	rts
.L18:
	bne r1, r0, .L20
.L19:
	moveq r1, #2
	rts
.L20:
	moveq r1, #1
	rts
.size ext64value,.-ext64value
.section .text,"ax"
.global inverted
.type inverted,@function
.align 16
inverted:
	move.l r3, r1
	moveq r4, #9
	bhi r3, r4, .L23
.L22:
	moveq r3, #1
	bra .L24
.L23:
	moveq r3, #0
.L24:
	bne r2, r0, .L26
.L25:
	bne r3, r0, .L27
	bra .L28
.L26:
	bne r3, r0, .L28
.L27:
	moveq r1, #2
	rts
.L28:
	moveq r1, #1
	rts
.size inverted,.-inverted
.section .text,"ax"
.global range
.type range,@function
.align 16
range:
	sub.l r3, r1, #48
	moveq r4, #9
	bhi r3, r4, .Lcmp4
	moveq r3, #1
	bra .Lcmpe4
.Lcmp4:
	moveq r3, #0
.Lcmpe4:
	bne r2, r0, .L32
.L31:
	bne r3, r0, .L33
	bra .L34
.L32:
	bne r3, r0, .L34
.L33:
	moveq r1, #2
	rts
.L34:
	moveq r1, #1
	rts
.size range,.-range
