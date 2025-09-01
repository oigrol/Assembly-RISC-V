.data
op1: .word 0x12345678
op2: .word 0x00C0FFEE
op3: .word 0xBAADF00D
op4: .word 0xFEEDFACE
str_uguale: .string "Uguale!\n"
str_diversa: .string "Diversa!\n"

.text
main:
    li a7, 4
    li t2, 2
    
    la t0, op1
    lw t1, 0(t0)
    divu t3, t1, t2
    srli t4, t1, 1
    la a0, str_uguale
    beq t3, t4, salto1
    la a0, str_diversa
salto1: ecall
    
    la t0, op2
    lw t1, 0(t0)
    divu t3, t1, t2
    srli t4, t1, 1
    la a0, str_uguale
    beq t3, t4, salto2
    la a0, str_diversa
salto2: ecall
    
    la t0, op3
    lw t1, 0(t0)
    divu t3, t1, t2
    srli t4, t1, 1
    la a0, str_uguale
    beq t3, t4, salto3
    la a0, str_diversa
salto3: ecall
    
    la t0, op4
    lw t1, 0(t0)
    divu t3, t1, t2
    srli t4, t1, 1
    la a0, str_uguale
    beq t3, t4, salto4
    la a0, str_diversa
salto4: ecall

    li a7, 10
    ecall