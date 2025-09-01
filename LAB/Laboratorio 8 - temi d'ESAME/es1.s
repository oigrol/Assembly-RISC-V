.data
ora_in: .byte 12, 47
ora_out: .byte 18, 14
X: .byte 1 #euro per ogni periodo
Y: .byte 40 #minuti che costituiscono un periodo

.text
main:	la a0, ora_in
	la a1, ora_out
	la t0, X
	lbu a2, 0(t0)
	la t0, Y
	lbu a3, 0(t0)
	jal costoParcheggio
	li a7, 1 #stampa int
	ecall
	li a7, 10
    ecall
	

costoParcheggio: lbu t0, 0(a0)
	lbu t1, 0(a1)
	li t2, 60
	mul t0, t0, t2 #trasformo ore in minuti
	mul t1, t1, t2
	lbu t2, 1(a0)
	lbu t3, 1(a1)
	add t0, t0, t2 #12.47 in minuti
	add t1, t1, t3 #18.14 in minuti
	sub t1, t1, t0 #minuti di permanenza
	divu t3, t1, a3 #num periodi interi
	remu t4, t1, a3 #num minuti in più
    beq t4, zero, skip
	addi t3, t3, 1 #num periodi da pagare
skip:
	mul a0, t3, a2 #costo parcheggio
	jr ra