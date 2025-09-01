.equ DIM, 5
.data
vet1: .word 56, 12, 98, 129, 58
vet2: .word 1, 0, 245, 129, 12
risultato: .zero DIM

.text
main:	la a0, vet1
	la a1, vet2
	la a2, risultato
	li a3, DIM
	jal DistanzaHamming
	li a7, 10
	ecall

DistanzaHamming: li t5, 0 #salva distanza di hamming
    lw t0, 0(a0)
	lw t1, 0(a1)
	xor t2, t1, t0 #se bit uguali 0, se bit diversi 1
	
ciclo_in:  beq t2, zero, ciclo_ext
	andi t3, t2, 1 #se bit 1 -> diversi -> t3 ha 1->diversi | t3 ha 0->uguali
	beq t3, zero, no_incremento
	addi t5, t5, 1
no_incremento:
	srli t2, t2, 1
	j ciclo_in

ciclo_ext: beq a3, zero, fine
    mv t6, a0
    mv a0, t5
    li a7, 1
    ecall
    sb a0, 0(a2)
    mv a0, t6
    addi a0, a0, 4
    addi a1, a1, 4
    addi a2,a2,1
    addi a3, a3, -1
    j DistanzaHamming

fine: 
    jr ra
	
	#andi con 1
	#shift a dx vado a confrontare bit per bit