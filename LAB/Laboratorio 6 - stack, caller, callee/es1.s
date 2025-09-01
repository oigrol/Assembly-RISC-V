.equ '0', 48
.equ 'A', 65

.data
number:	.word 141592653
base:	.byte 8
#si vuole rappresentare numero in base 8

.text
main:
    la t0, base
    lb t1, 0(t0)
    la t0, number
    lw t2, 0(t0)
    li t0, 0 #numero di cifre da stampare
    
ciclo1:
    remu t3, t2, t1 #numero%base
    addi t0, t0, 1
    addi sp, sp, -4
    sw t3, 0(sp)
    divu t2, t2, t1
    bne t2, zero, ciclo1
    
    li t1, 10 #max numero
    li a7, 11 #print char
ciclo2:
    lw a0, 0(sp) #partendo da ultimo resto trovato
    	# controlla se la cifra è numerica (minore di 10) o un carattere
    bltu a0, t1, numero #minore di 10
    addi a0, a0, -10
    addi a0, a0, 'A' #altrimenti e un carattere lo converto
    j stampaCifra
numero: addi a0, a0, '0'
stampaCifra:
    ecall
    addi sp, sp, 4
    addi t0, t0, -1
    bne t0, zero, ciclo2
    
    li a7, 10
    ecall