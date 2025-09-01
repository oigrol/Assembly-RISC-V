.equ '\n', 10

.data
input:	.word 19

.text
main:
    la t0, input
    lw a0, 0(t0)
    jal calcolaSuccessivo
    li a7, 10
    ecall

calcolaSuccessivo:
    li s1, 2
    remu t2, a0, s1 #se c%2 = 0 pari, altrimenti dispari
    #oppure: andi t0, a0, 1 -> AND bit a bit tra a0 e il numero 1 (000000...01)
    #                       -> restituisce 1 se il bit meno significativo di a0 ? 1 ? il numero ? dispari. 0 se quel bit ? 0 ? il numero ? pari.
    #        beq t0, zero, pari
    beq t2, zero, pari
    li t0, 3
    mul a0, a0, t0 #3*c
    addi a0, a0, 1 #3*c + 1
    j fine
pari:
    srai a0, a0, 1 #c/2 // oppure: div a0, a0, s1
fine:
    mv t0, a0
    li a7, 1
    ecall
    li a0, '\n'
    li a7, 11
    ecall
    mv a0, t0
    li t3, 1
    bne a0, t3, calcolaSuccessivo
    jr ra