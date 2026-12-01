.section .text,"ax"
.global sq0
.type sq0,@function
.align 16
sq0:
	sext.l r1, r1
	divs.l r1, r1, #1
	sext.l r1, r1
	rts
.size sq0,.-sq0
.section .text,"ax"
.global sr0
.type sr0,@function
.align 16
sr0:
	mods.l r1, r1, #1
	sext.l r1, r1
	rts
.size sr0,.-sr0
.section .text,"ax"
.global sq1
.type sq1,@function
.align 16
sq1:
	moveq r2, #-1
	sext.l r1, r1
	divs.l r1, r1, r2
	sext.l r1, r1
	rts
.size sq1,.-sq1
.section .text,"ax"
.global sr1
.type sr1,@function
.align 16
sr1:
	mods.l r1, r1, #4294967295
	sext.l r1, r1
	rts
.size sr1,.-sr1
.section .text,"ax"
.global sq2
.type sq2,@function
.align 16
sq2:
	sext.l r1, r1
	asr.q r2, r1, #63
	lsr.q r2, r2, #63
	add.q r1, r1, r2
	asr.q r1, r1, #1
	sext.l r1, r1
	rts
.size sq2,.-sq2
.section .text,"ax"
.global sr2
.type sr2,@function
.align 16
sr2:
	sext.l r1, r1
	asr.q r2, r1, #63
	lsr.q r2, r2, #63
	add.q r1, r1, r2
	and.q r1, r1, #1
	sub.l r1, r1, r2
	sext.l r1, r1
	rts
.size sr2,.-sr2
.section .text,"ax"
.global sq3
.type sq3,@function
.align 16
sq3:
	sext.l r2, r1
	mulu.q r1, r2, #2863311531
	asr.q r1, r1, #33
	lsr.q r2, r2, #63
	add.l r1, r1, r2
	sext.l r1, r1
	rts
.size sq3,.-sq3
.section .text,"ax"
.global sr3
.type sr3,@function
.align 16
sr3:
	sext.l r3, r1
	mulu.q r2, r3, #2863311531
	asr.q r2, r2, #33
	lsr.q r3, r3, #63
	add.l r2, r2, r3
	mulu.l r2, r2, #3
	sub.l r1, r1, r2
	sext.l r1, r1
	rts
.size sr3,.-sr3
.section .text,"ax"
.global sq4
.type sq4,@function
.align 16
sq4:
	sext.l r2, r1
	mulu.q r1, r2, #2454267027
	asr.q r1, r1, #34
	lsr.q r2, r2, #63
	add.l r1, r1, r2
	sext.l r1, r1
	rts
.size sq4,.-sq4
.section .text,"ax"
.global sr4
.type sr4,@function
.align 16
sr4:
	sext.l r3, r1
	mulu.q r2, r3, #2454267027
	asr.q r2, r2, #34
	lsr.q r3, r3, #63
	add.l r2, r2, r3
	mulu.l r2, r2, #7
	sub.l r1, r1, r2
	sext.l r1, r1
	rts
.size sr4,.-sr4
.section .text,"ax"
.global sq5
.type sq5,@function
.align 16
sq5:
	sext.l r2, r1
	mulu.q r1, r2, #1717986919
	asr.q r1, r1, #34
	lsr.q r2, r2, #63
	add.l r1, r1, r2
	sext.l r1, r1
	rts
.size sq5,.-sq5
.section .text,"ax"
.global sr5
.type sr5,@function
.align 16
sr5:
	sext.l r3, r1
	mulu.q r2, r3, #1717986919
	asr.q r2, r2, #34
	lsr.q r3, r3, #63
	add.l r2, r2, r3
	mulu.l r2, r2, #10
	sub.l r1, r1, r2
	sext.l r1, r1
	rts
.size sr5,.-sr5
.section .text,"ax"
.global sq6
.type sq6,@function
.align 16
sq6:
	sext.l r2, r1
	mulu.q r1, r2, #1374389535
	asr.q r1, r1, #37
	lsr.q r2, r2, #63
	add.l r1, r1, r2
	sext.l r1, r1
	rts
.size sq6,.-sq6
.section .text,"ax"
.global sr6
.type sr6,@function
.align 16
sr6:
	sext.l r3, r1
	mulu.q r2, r3, #1374389535
	asr.q r2, r2, #37
	lsr.q r3, r3, #63
	add.l r2, r2, r3
	mulu.l r2, r2, #100
	sub.l r1, r1, r2
	sext.l r1, r1
	rts
.size sr6,.-sr6
.section .text,"ax"
.global sq7
.type sq7,@function
.align 16
sq7:
	sext.l r2, r1
	mulu.q r1, r2, #274877907
	asr.q r1, r1, #38
	lsr.q r2, r2, #63
	add.l r1, r1, r2
	sext.l r1, r1
	rts
.size sq7,.-sq7
.section .text,"ax"
.global sr7
.type sr7,@function
.align 16
sr7:
	sext.l r3, r1
	mulu.q r2, r3, #274877907
	asr.q r2, r2, #38
	lsr.q r3, r3, #63
	add.l r2, r2, r3
	mulu.l r2, r2, #1000
	sub.l r1, r1, r2
	sext.l r1, r1
	rts
.size sr7,.-sr7
.section .text,"ax"
.global sq8
.type sq8,@function
.align 16
sq8:
	sext.l r2, r1
	mulu.q r1, r2, #6700417
	asr.q r1, r1, #32
	lsr.q r2, r2, #63
	add.l r1, r1, r2
	sext.l r1, r1
	rts
.size sq8,.-sq8
.section .text,"ax"
.global sr8
.type sr8,@function
.align 16
sr8:
	sext.l r3, r1
	mulu.q r2, r3, #6700417
	asr.q r2, r2, #32
	lsr.q r3, r3, #63
	add.l r2, r2, r3
	mulu.l r2, r2, #641
	sub.l r1, r1, r2
	sext.l r1, r1
	rts
.size sr8,.-sr8
.section .text,"ax"
.global sq9
.type sq9,@function
.align 16
sq9:
	sext.l r2, r1
	mulu.q r1, r2, #2147450881
	asr.q r1, r1, #47
	lsr.q r2, r2, #63
	add.l r1, r1, r2
	sext.l r1, r1
	rts
.size sq9,.-sq9
.section .text,"ax"
.global sr9
.type sr9,@function
.align 16
sr9:
	sext.l r3, r1
	mulu.q r2, r3, #2147450881
	asr.q r2, r2, #47
	lsr.q r3, r3, #63
	add.l r2, r2, r3
	mulu.l r2, r2, #65537
	sub.l r1, r1, r2
	sext.l r1, r1
	rts
.size sr9,.-sr9
.section .text,"ax"
.global sq10
.type sq10,@function
.align 16
sq10:
	sext.l r1, r1
	asr.q r2, r1, #63
	lsr.q r2, r2, #34
	add.q r1, r1, r2
	asr.q r1, r1, #30
	sext.l r1, r1
	rts
.size sq10,.-sq10
.section .text,"ax"
.global sr10
.type sr10,@function
.align 16
sr10:
	sext.l r1, r1
	asr.q r2, r1, #63
	lsr.q r2, r2, #34
	add.q r1, r1, r2
	and.q r1, r1, #1073741823
	sub.l r1, r1, r2
	sext.l r1, r1
	rts
.size sr10,.-sr10
.section .text,"ax"
.global sq11
.type sq11,@function
.align 16
sq11:
	sext.l r2, r1
	mulu.q r1, r2, #1073741825
	asr.q r1, r1, #61
	lsr.q r2, r2, #63
	add.l r1, r1, r2
	sext.l r1, r1
	rts
.size sq11,.-sq11
.section .text,"ax"
.global sr11
.type sr11,@function
.align 16
sr11:
	sext.l r3, r1
	mulu.q r2, r3, #1073741825
	asr.q r2, r2, #61
	lsr.q r3, r3, #63
	add.l r2, r2, r3
	mulu.l r2, r2, #2147483647
	sub.l r1, r1, r2
	sext.l r1, r1
	rts
.size sr11,.-sr11
.section .text,"ax"
.global sq12
.type sq12,@function
.align 16
sq12:
	sext.l r2, r1
	mulu.q r1, r2, #2863311531
	asr.q r1, r1, #33
	lsr.q r2, r2, #63
	add.l r1, r1, r2
	neg.l r1, r1
	sext.l r1, r1
	rts
.size sq12,.-sq12
.section .text,"ax"
.global sr12
.type sr12,@function
.align 16
sr12:
	sext.l r3, r1
	mulu.q r2, r3, #2863311531
	asr.q r2, r2, #33
	lsr.q r3, r3, #63
	add.l r2, r2, r3
	neg.l r2, r2
	mulu.l r2, r2, #4294967293
	sub.l r1, r1, r2
	sext.l r1, r1
	rts
.size sr12,.-sr12
.section .text,"ax"
.global sq13
.type sq13,@function
.align 16
sq13:
	sext.l r2, r1
	mulu.q r1, r2, #2454267027
	asr.q r1, r1, #34
	lsr.q r2, r2, #63
	add.l r1, r1, r2
	neg.l r1, r1
	sext.l r1, r1
	rts
.size sq13,.-sq13
.section .text,"ax"
.global sr13
.type sr13,@function
.align 16
sr13:
	sext.l r3, r1
	mulu.q r2, r3, #2454267027
	asr.q r2, r2, #34
	lsr.q r3, r3, #63
	add.l r2, r2, r3
	neg.l r2, r2
	mulu.l r2, r2, #4294967289
	sub.l r1, r1, r2
	sext.l r1, r1
	rts
.size sr13,.-sr13
.section .text,"ax"
.global sq14
.type sq14,@function
.align 16
sq14:
	sext.l r1, r1
	asr.q r2, r1, #63
	lsr.q r2, r2, #54
	add.q r1, r1, r2
	asr.q r1, r1, #10
	neg.l r1, r1
	sext.l r1, r1
	rts
.size sq14,.-sq14
.section .text,"ax"
.global sr14
.type sr14,@function
.align 16
sr14:
	sext.l r1, r1
	asr.q r2, r1, #63
	lsr.q r2, r2, #54
	add.q r1, r1, r2
	and.q r1, r1, #1023
	sub.l r1, r1, r2
	sext.l r1, r1
	rts
.size sr14,.-sr14
.section .text,"ax"
.global sq15
.type sq15,@function
.align 16
sq15:
	sext.l r2, r1
	mulu.q r1, r2, #1073741825
	asr.q r1, r1, #61
	lsr.q r2, r2, #63
	add.l r1, r1, r2
	neg.l r1, r1
	sext.l r1, r1
	rts
.size sq15,.-sq15
.section .text,"ax"
.global sr15
.type sr15,@function
.align 16
sr15:
	sext.l r3, r1
	mulu.q r2, r3, #1073741825
	asr.q r2, r2, #61
	lsr.q r3, r3, #63
	add.l r2, r2, r3
	neg.l r2, r2
	mulu.l r2, r2, #2147483649
	sub.l r1, r1, r2
	sext.l r1, r1
	rts
.size sr15,.-sr15
.section .text,"ax"
.global sq16
.type sq16,@function
.align 16
sq16:
	moveq r2, #-2147483648
	sext.l r1, r1
	divs.l r1, r1, r2
	sext.l r1, r1
	rts
.size sq16,.-sq16
.section .text,"ax"
.global sr16
.type sr16,@function
.align 16
sr16:
	mods.l r1, r1, #2147483648
	sext.l r1, r1
	rts
.size sr16,.-sr16
.section .text,"ax"
.global uq0
.type uq0,@function
.align 16
uq0:
	move.l r1, r1
	rts
.size uq0,.-uq0
.section .text,"ax"
.global ur0
.type ur0,@function
.align 16
ur0:
	and.l r1, r1, #0
	rts
.size ur0,.-ur0
.section .text,"ax"
.global uq1
.type uq1,@function
.align 16
uq1:
	move.l r1, r1
	lsr.l r1, r1, #1
	rts
.size uq1,.-uq1
.section .text,"ax"
.global ur1
.type ur1,@function
.align 16
ur1:
	and.l r1, r1, #1
	rts
.size ur1,.-ur1
.section .text,"ax"
.global uq2
.type uq2,@function
.align 16
uq2:
	move.l r1, r1
	mulu.q r1, r1, #2863311531
	lsr.q r1, r1, #33
	rts
.size uq2,.-uq2
.section .text,"ax"
.global ur2
.type ur2,@function
.align 16
ur2:
	move.l r2, r1
	mulu.q r2, r2, #2863311531
	lsr.q r2, r2, #33
	mulu.l r2, r2, #3
	sub.l r1, r1, r2
	rts
.size ur2,.-ur2
.section .text,"ax"
.global uq3
.type uq3,@function
.align 16
uq3:
	move.l r2, r1
	mulu.q r1, r2, #613566757
	lsr.q r1, r1, #1
	lsl.q r2, r2, #31
	add.q r1, r1, r2
	lsr.q r1, r1, #34
	rts
.size uq3,.-uq3
.section .text,"ax"
.global ur3
.type ur3,@function
.align 16
ur3:
	move.l r3, r1
	mulu.q r2, r3, #613566757
	lsr.q r2, r2, #1
	lsl.q r3, r3, #31
	add.q r2, r2, r3
	lsr.q r2, r2, #34
	mulu.l r2, r2, #7
	sub.l r1, r1, r2
	rts
.size ur3,.-ur3
.section .text,"ax"
.global uq4
.type uq4,@function
.align 16
uq4:
	move.l r1, r1
	mulu.q r1, r1, #3435973837
	lsr.q r1, r1, #35
	rts
.size uq4,.-uq4
.section .text,"ax"
.global ur4
.type ur4,@function
.align 16
ur4:
	move.l r2, r1
	mulu.q r2, r2, #3435973837
	lsr.q r2, r2, #35
	mulu.l r2, r2, #10
	sub.l r1, r1, r2
	rts
.size ur4,.-ur4
.section .text,"ax"
.global uq5
.type uq5,@function
.align 16
uq5:
	move.l r1, r1
	mulu.q r1, r1, #1374389535
	lsr.q r1, r1, #37
	rts
.size uq5,.-uq5
.section .text,"ax"
.global ur5
.type ur5,@function
.align 16
ur5:
	move.l r2, r1
	mulu.q r2, r2, #1374389535
	lsr.q r2, r2, #37
	mulu.l r2, r2, #100
	sub.l r1, r1, r2
	rts
.size ur5,.-ur5
.section .text,"ax"
.global uq6
.type uq6,@function
.align 16
uq6:
	move.l r1, r1
	mulu.q r1, r1, #274877907
	lsr.q r1, r1, #38
	rts
.size uq6,.-uq6
.section .text,"ax"
.global ur6
.type ur6,@function
.align 16
ur6:
	move.l r2, r1
	mulu.q r2, r2, #274877907
	lsr.q r2, r2, #38
	mulu.l r2, r2, #1000
	sub.l r1, r1, r2
	rts
.size ur6,.-ur6
.section .text,"ax"
.global uq7
.type uq7,@function
.align 16
uq7:
	move.l r1, r1
	mulu.q r1, r1, #6700417
	lsr.q r1, r1, #32
	rts
.size uq7,.-uq7
.section .text,"ax"
.global ur7
.type ur7,@function
.align 16
ur7:
	move.l r2, r1
	mulu.q r2, r2, #6700417
	lsr.q r2, r2, #32
	mulu.l r2, r2, #641
	sub.l r1, r1, r2
	rts
.size ur7,.-ur7
.section .text,"ax"
.global uq8
.type uq8,@function
.align 16
uq8:
	move.l r1, r1
	mulu.q r1, r1, #4294901761
	lsr.q r1, r1, #48
	rts
.size uq8,.-uq8
.section .text,"ax"
.global ur8
.type ur8,@function
.align 16
ur8:
	move.l r2, r1
	mulu.q r2, r2, #4294901761
	lsr.q r2, r2, #48
	mulu.l r2, r2, #65537
	sub.l r1, r1, r2
	rts
.size ur8,.-ur8
.section .text,"ax"
.global uq9
.type uq9,@function
.align 16
uq9:
	move.l r1, r1
	lsr.l r1, r1, #31
	rts
.size uq9,.-uq9
.section .text,"ax"
.global ur9
.type ur9,@function
.align 16
ur9:
	and.l r1, r1, #2147483647
	rts
.size ur9,.-ur9
.section .text,"ax"
.global uq10
.type uq10,@function
.align 16
uq10:
	move.l r2, #0xffffffff
	move.l r1, r1
	divu.l r1, r1, r2
	rts
.size uq10,.-uq10
.section .text,"ax"
.global ur10
.type ur10,@function
.align 16
ur10:
	move.l r2, #0xffffffff
	move.l r1, r1
	mod.l r1, r1, r2
	rts
.size ur10,.-ur10
.section .text,"ax"
.global lq
.type lq,@function
.align 16
lq:
	divs.q r1, r1, #10
	rts
.size lq,.-lq
.section .text,"ax"
.global ulq
.type ulq,@function
.align 16
ulq:
	divu.q r1, r1, #10
	rts
.size ulq,.-ulq
