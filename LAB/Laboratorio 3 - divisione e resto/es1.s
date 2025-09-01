.data
numero: .byte 67
str_pari: .string "Numero Pari!\n"
str_dispari: .string "Numero Dispari!\n"

.text
main:
    la t0, numero
    lbu t1, 0(t0)
    li t0, 2
    remu t2, t1, t0
    beq t2, zero, pari
    #else è dispari
    li a7, 4
    la a0, str_dispari
    ecall
    j end
    
pari: 
    li a7, 4
    la a0, str_pari
    ecall
    
end:
    li a7, 10
    ecall
    
    #o meglio
    
#main:	la t0, numero
#	lbu t1, 0(t0)
#	li a7, 4
#
#	# primo metodo: resto della divisione per 2
#	la a0, pari
#	li t0, 2
#	remu t2, t1, t0
#	beq t2, zero, salto1
#	la a0, dispari
#salto1: ecall