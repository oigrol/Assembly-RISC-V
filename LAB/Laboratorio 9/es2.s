.equ '%', 37
.equ '\0',0

.data
str_orig: .string "% nella citta' dolente, % nell'eterno dolore, % tra la perduta gente"
str_sost: .string "per me si va"
str_new: .zero 200

.text
main:	la a0, str_orig
	la a1, str_sost
	la a2, str_new
	jal sostituisci
    
    li a7, 4
    la a0, str_new
    ecall
    
	li a7, 10
	ecall

sostituisci: 
    addi sp, sp, -4
    sw a1, 0(sp)
    li t2, '%'
	li t3, '\0'
    
sost:
    lb t0, 0(a0)
	beq t0, t2, ciclo
	sb t0, 0(a2)
    addi a2, a2, 1
	beq t0, t3, fine
	addi a0, a0, 1
    j sost

ciclo: lb t1, 0(a1) 
    beq t1, t3, fine_ciclo
    sb t1, 0(a2)
	addi a2, a2, 1
    addi a1, a1, 1
    j ciclo
fine_ciclo:
    addi a0, a0, 1
    lw a1, 0(sp) #ripristina a1 dal valore salvato
    addi sp, sp, 4
	j sostituisci
	
fine:	jr ra