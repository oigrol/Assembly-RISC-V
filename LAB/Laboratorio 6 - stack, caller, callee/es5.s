.data
matr: .word 1, 41, 42, 13, 56, 23, 73, 9, 50
output: .string "Il determinante vale: \n"

.text
main:
    la t0, matr
    lw a0, 0(t0) #a1
    lw a1, 4(t0) #b1
    lw a2, 8(t0)  #c1
    lw a3, 12(t0) #a2
    lw a4, 16(t0) #b2
    lw a5, 20(t0) #c2
    lw a6, 24(t0)  #a3
    lw a7, 28(t0) #b3
    lw t1, 32(t0) #c3
    addi sp, sp, -4
    sw t1, 0(sp)
    jal determinante3x3
    
    lw t1, 0(sp)
    addi sp, sp, 4
    
    mv t0, a0
    la a0, output
    li a7, 4
    ecall
    mv a0, t0
    li a7, 1
    ecall
    
    li a7, 10
    ecall
    
determinante3x3:
    #salvo a1, b1, c1 e ra in stack 4*5=20
    addi sp, sp, -20
    sw s0, 0(sp)
    sw s1, 4(sp)
    sw s2, 8(sp)
    sw s3, 12(sp)
    sw ra, 16(sp)
    
    mv s0, a0
    mv s1, a1
    mv s2, a2
    
    mv a0, a4
    mv a1, a5
    mv a2, a7
    lw a3, 20(sp)
    jal determinante2x2 #in a0 ritorna il risultato
    mul s0, s0, a0
        
    mv a0, a3
    mv a1, a5
    mv a2, a6
    lw a3, 20(sp)
    jal determinante2x2 #in a0 ritorna il risultato
    mul s1, s1, a0
    
    mv a0, a3
    mv a1, a4
    mv a2, a6
    mv a3, a7
    jal determinante2x2 #in a0 ritorna il risultato
    mul s2, s2, a0
    sub a0, s0, s1
    add a0, a0, s2
    
    lw s0, 0(sp)	# rispristina ra e s0-s3
    lw s1, 4(sp)
    lw s2, 8(sp)
    lw s3, 12(sp)
    lw ra, 16(sp)
    addi sp, sp, 20
    jr ra
    
determinante2x2:
    mul t0, a0, a3 #a1*b2
    mul t1, a2, a1 #a2*b1
    sub t0, t0, t1
    mv a0, t0
    jr ra