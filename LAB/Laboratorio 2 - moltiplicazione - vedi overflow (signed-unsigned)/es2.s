.equ '\n' 10

#La moltiplicazione fra numeri in complemento a 2 (signed) ? rappresentabile su 32 bit se:
#- i 33 bit alti sono 0 il risultato ? positivo
#- i 33 bit alti sono 1 il risultato ? negativo

.data
op1: .word 0x0000D000
op2: .word 0xFFFFD000
overflow_message: .string "\nLa moltiplicazione ha generato un overflow\n"

.text
main:
    la t0, op1
    lw t1, 0(t0)
    la t0, op2
    lw t2, 0(t0)
    li t3, 31 #shift di 31 a sx mi
    
    #verfica overflow signed: op1*op1
    mul a0, t1, t1
    mulh t0, t1, t1
    sra t4, a0, t3 #shift right arithmetic -> sra rd, rs1, rs2 #rd = rs1 >>> rs2	
    #t4 contiene il valore del segno 0 se +, 1 se -
    #confronto segno t4 con segno esteso t0
    beq t0, t4, molt_1 #se segno esteso = segno -> no overflow
    #else overflow
    li a7, 4
    la a0, overflow_message
    ecall
    j newline1
    
molt_1:
    li a7, 1
    ecall
    
newline1:
    li a7, 11
    li a0, '\n'
    ecall
    
    #verfica overflow signed: op2*op2
    mul a0, t2, t2
    mulh t0, t2, t2
    sra t4, a0, t3 #shift right arithmetic -> sra rd, rs1, rs2 #rd = rs1 >>> rs2	
    #t4 contiene il valore del segno 0 se +, 1 se -
    #confronto segno t4 con segno esteso t0
    beq t0, t4, molt_2 #se segno esteso = segno -> no overflow
    #else overflow
    li a7, 4
    la a0, overflow_message
    ecall
    j newline2
    
molt_2:
    li a7, 1
    ecall
    
newline2:
    li a7, 11
    li a0, '\n'
    ecall
    
    #verfica overflow signed: op1*op2
    mul a0, t1, t2
    mulh t0, t1, t2
    sra t4, a0, t3 #shift right arithmetic -> sra rd, rs1, rs2 #rd = rs1 >>> rs2	
    #t4 contiene il valore del segno 0 se +, 1 se -
    #confronto segno t4 con segno esteso t0
    beq t0, t4, molt_3 #se segno esteso = segno -> no overflow
    #else overflow
    li a7, 4
    la a0, overflow_message
    ecall
    j fine
    
molt_3:
    li a7, 1
    ecall
    
fine:
    li a7, 10
    ecall