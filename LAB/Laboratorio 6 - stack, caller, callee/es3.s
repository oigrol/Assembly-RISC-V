.equ '\n', 10

.data
input:	.word 19
output: .string "Numero di elementi nella sequenza di Collatz: "

.text
main:
    # visualizza il numero iniziale della sequenza
    la t0, input
    lw a0, 0(t0)
    li a7, 1
    ecall
    li a0, '\n'
    li a7, 11
    ecall
    
    #calcola elementi sequenza
    lw a0, 0(t0)
    jal sequenzaDiCollatz
    mv t0, a0
    
    li a7, 4
    la a0, output
    ecall
    
    mv a0, t0
    li a7, 1
    ecall

    li a7, 10
    ecall

sequenzaDiCollatz:
    #salvo variabili in stack -> devi salvare ra s0 s1
    #ATT: Se una funzione (sequenzaDiCollatz) usa registri s*, 
    #ha l'obbligo di salvare il loro valore attuale all'inizio e
    #ripristinarlo alla fine, in modo da non alterare lo stato
    #della funzione chiamante.
    addi sp, sp, -12
    sw ra, 8(sp)
    sw s0, 4(sp)
    sw s1, 0(sp)
    li s0, 1 #num elementi successione
    li s1, 1
ciclo:
    beq a0, s1, fine_ciclo #se 1 termina
    jal calcolaSuccessivo
    addi s0, s0, 1
    j ciclo #altrimenti continua
fine_ciclo:
    mv a0, s0 #num elementi successione
    lw s1, 0(sp)
    lw s0, 4(sp)
    lw ra, 8(sp)
    addi sp, sp, 12
    jr ra
        
calcolaSuccessivo:
    li s2, 2
    remu t2, a0, s2 #se c%2 = 0 pari, altrimenti dispari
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
    jr ra