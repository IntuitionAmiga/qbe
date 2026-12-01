.section .text,"ax"
.global dv
.type dv,@function
.align 16
dv:
	move.l r1, r1
	mulu.q r1, r1, #3435973837
	lsr.q r1, r1, #35
	rts
.size dv,.-dv
.section .text,"ax"
.global rm
.type rm,@function
.align 16
rm:
	move.l r1, r1
	mod.l r1, r1, #10
	rts
.size rm,.-rm
.section .text,"ax"
.global sdv
.type sdv,@function
.align 16
sdv:
	sext.l r1, r1
	divs.l r1, r1, #10
	sext.l r1, r1
	rts
.size sdv,.-sdv
.section .text,"ax"
.global srm
.type srm,@function
.align 16
srm:
	mods.l r1, r1, #10
	sext.l r1, r1
	rts
.size srm,.-srm
.section .text,"ax"
.global ldv
.type ldv,@function
.align 16
ldv:
	divu.q r1, r1, #10
	rts
.size ldv,.-ldv
.section .text,"ax"
.global dvv
.type dvv,@function
.align 16
dvv:
	move.l r4, r2
	move.l r3, r1
	divu.l r1, r3, r4
	rts
.size dvv,.-dvv
