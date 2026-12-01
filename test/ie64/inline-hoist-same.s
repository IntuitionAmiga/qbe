.section .text,"ax"
.local ee_isdigit
.type ee_isdigit,@function
.align 16
ee_isdigit:
	and.q r1, r1, #0xff
	sub.l r1, r1, #48
	moveq r2, #9
	bhi r1, r2, .Lcmp0
	moveq r1, #1
	bra .Lcmpe0
.Lcmp0:
	moveq r1, #0
.Lcmpe0:
	rts
.size ee_isdigit,.-ee_isdigit
.section .text,"ax"
.local core_state_transition
.type core_state_transition,@function
.align 16
core_state_transition:
	load.q r4, (r1)
	load.b r3, (r4)
	bne r3, r0, .L4
.L3:
	moveq r3, #0
	bra .L64
.L4:
	moveq r5, #44
	moveq r6, #0
	bne r3, r5, .Lcmp1
	moveq r6, #1
.Lcmp1:
	move.q r5, r4
	add.q r4, r4, #1
	bne r6, r0, .L63
.L5:
	sub.l r6, r3, #48
	moveq r7, #9
	bls r6, r7, .L21
.L6:
	moveq r6, #43
	beq r3, r6, .L12
.L7:
	moveq r6, #45
	beq r3, r6, .L12
.L8:
	moveq r5, #46
	beq r3, r5, .L10
.L9:
	load.l r3, 4(r2)
	add.l r3, r3, #1
	store.l r3, 4(r2)
	load.l r3, (r2)
	add.l r3, r3, #1
	store.l r3, (r2)
	bra .L58
.L10:
	load.l r3, (r2)
	add.l r3, r3, #1
	store.l r3, (r2)
	moveq r3, #5
	bra .L30
.L12:
	load.l r3, (r2)
	add.l r3, r3, #1
	store.l r3, (r2)
	load.b r3, (r4)
	bne r3, r0, .L14
.L13:
	moveq r3, #2
	bra .L64
.L14:
	move.q r4, r5
	moveq r5, #44
	add.q r4, r4, #2
	beq r3, r5, .L20
.L16:
	sub.l r5, r3, #48
	moveq r6, #9
	bhi r5, r6, .Lcmp2
	moveq r5, #1
	bra .Lcmpe2
.Lcmp2:
	moveq r5, #0
.Lcmpe2:
	load.l r6, 8(r2)
	add.l r6, r6, #1
	store.l r6, 8(r2)
	beq r5, r0, .L18
.L17:
	moveq r3, #4
	bra .L23
.L18:
	moveq r5, #46
	bne r3, r5, .L58
.L19:
	moveq r3, #5
	bra .L30
.L20:
	moveq r3, #2
	bra .L64
.L21:
	load.l r3, (r2)
	add.l r3, r3, #1
	store.l r3, (r2)
	moveq r3, #4
.L23:
	load.b r5, (r4)
	beq r5, r0, .L64
.L24:
	moveq r6, #44
	add.q r4, r4, #1
	beq r5, r6, .L64
.L25:
	moveq r6, #46
	beq r5, r6, .L28
.L26:
	sub.l r5, r5, #48
	moveq r6, #9
	bls r5, r6, .L23
.L27:
	load.l r3, 16(r2)
	add.l r3, r3, #1
	store.l r3, 16(r2)
	bra .L58
.L28:
	load.l r3, 16(r2)
	add.l r3, r3, #1
	store.l r3, 16(r2)
	moveq r3, #5
.L30:
	load.b r5, (r4)
	beq r5, r0, .L64
.L31:
	moveq r6, #44
	moveq r7, #0
	bne r5, r6, .Lcmp3
	moveq r7, #1
.Lcmp3:
	move.q r6, r4
	add.q r4, r4, #1
	bne r7, r0, .L64
.L32:
	moveq r7, #69
	beq r5, r7, .L38
.L33:
	moveq r7, #101
	beq r5, r7, .L37
.L34:
	sub.l r5, r5, #48
	moveq r6, #9
	bls r5, r6, .L30
.L35:
	move.q r3, r4
	load.l r4, 20(r2)
	add.l r4, r4, #1
	store.l r4, 20(r2)
	move.q r4, r3
	bra .L58
.L37:
	move.q r3, r4
	bra .L39
.L38:
	move.q r3, r4
.L39:
	move.q r4, r6
	load.l r5, 20(r2)
	add.l r5, r5, #1
	store.l r5, 20(r2)
	load.b r5, (r3)
	bne r5, r0, .L42
.L40:
	move.q r4, r3
	moveq r3, #3
	bra .L64
.L42:
	moveq r3, #44
	moveq r6, #0
	bne r5, r3, .Lcmp4
	moveq r6, #1
.Lcmp4:
	add.q r3, r4, #2
	bne r6, r0, .L62
.L43:
	moveq r6, #43
	beq r5, r6, .L48
.L44:
	moveq r6, #45
	beq r5, r6, .L48
.L45:
	move.q r5, r3
	load.l r3, 12(r2)
	add.l r3, r3, #1
	store.l r3, 12(r2)
	move.q r4, r5
	bra .L58
.L48:
	move.q r5, r3
	load.l r3, 12(r2)
	add.l r3, r3, #1
	store.l r3, 12(r2)
	load.b r3, (r5)
	bne r3, r0, .L51
.L49:
	move.q r4, r5
	moveq r3, #6
	bra .L64
.L51:
	moveq r5, #44
	add.q r4, r4, #3
	beq r3, r5, .L61
.L52:
	sub.l r3, r3, #48
	moveq r5, #9
	bhi r3, r5, .Lcmp5
	moveq r3, #1
	bra .Lcmpe5
.Lcmp5:
	moveq r3, #0
.Lcmpe5:
	load.l r5, 24(r2)
	add.l r5, r5, #1
	store.l r5, 24(r2)
	beq r3, r0, .L58
.L53:
	moveq r3, #7
	moveq r7, #44
	moveq r8, #9
.L54:
	load.b r5, (r4)
	beq r5, r0, .L64
.L55:
	add.q r4, r4, #1
	beq r5, r7, .L64
.L56:
	sub.l r5, r5, #48
	bls r5, r8, .L54
.L57:
	load.l r3, 4(r2)
	add.l r3, r3, #1
	store.l r3, 4(r2)
.L58:
	load.b r3, (r4)
	bne r3, r0, .L60
.L59:
	moveq r3, #1
	bra .L64
.L60:
	moveq r3, #1
	bra .L64
.L61:
	moveq r3, #6
	bra .L64
.L62:
	move.q r4, r3
	moveq r3, #3
	bra .L64
.L63:
	moveq r3, #0
.L64:
	store.q r4, (r1)
	move.q r1, r3
	rts
.size core_state_transition,.-core_state_transition
