.equ DIM, 3
.data
mat1: .word 4, -45, 15565, 6458, 4531, 124, -548, 2124, 31000
mat2: .word 6, -5421, -547, -99, 4531, 1456, 4592, 118, 31999
indice: .word 2
vet_out: .zero DIM*4

.text
main:	la a0, mat1
	la a1, mat2
	la a2, vet_out
	li a3, DIM
	la t0, indice
	lw a4, 0(t0)
	jal variazione
	li a7, 10
	ecall

variazione: li t3, 4
	#a4 contiene i, a3 contiene DIM
	mul t2, a3, t3 #dimensione una riga
	mul t2, t2, a4 #dimensione righe da skippare
	add a0, a0, t2 #a0 parte da elemento di riga i
	
	mul t2, t3, a4 #dimensione colonne da skip -> poi fai +12 per andare a riga succ
	add a1, a1, t2 #t1 parte da elemento di colonna i
	li t3, 100
	
ciclo:	beq a3, zero, fine
	lw t0, 0(a0)
	lw t1, 0(a1)
	sub t4, t1, t0
	mul t4, t4, t3
	div t4, t4, t0 #contiene valore variazione primo elemento

    #stampa valori
    mv t5, a0
	mv a0, t4
	li a7, 1
	ecall
    mv a0, t5
    
    sw t4, 0(a2)
	addi a3, a3, -1
	addi a0, a0, 4
	addi a1, a1, 12
    addi a2, a2, 4
    j ciclo

fine:	jr ra