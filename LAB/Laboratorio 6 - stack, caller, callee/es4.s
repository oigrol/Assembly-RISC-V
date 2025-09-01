.data
matr: .word 10, 6, 7, 4
output: .string "Il determinante vale: \n"

.text
main:
    la t0, matr
    lw a0, 0(t0) #a1
    lw a1, 4(t0) #b1
    lw a2, 8(t0)  #a2
    lw a3, 12(t0) #b2 #arriva fino a 16 -> 4 valori -> 4 byte -> 16 bit
    jal determinante2x2 #in a0 ritorna il risultato
    mv t0, a0
    la a0, output
    li a7, 4
    ecall
    mv a0, t0
    li a7, 1
    ecall
    
    li a7, 10
    ecall
    
determinante2x2:
    mul t0, a0, a3 #a1*b2
    mul t1, a2, a1 #a2*b1
    sub t0, t0, t1
    mv a0, t0
    jr ra