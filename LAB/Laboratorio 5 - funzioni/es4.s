.equ dim, 7

.data
vettore: .word 15, 870, 1200, -21, -1000, 15003, -1039581

.text
main:
    la a0, vettore #La procedura riceve l’indirizzo del vettore in a0
    li a1, dim #e la sua lunghezza in a1, e salva il risultato in
    jal massimo #a0
    
    #Al termine della procedura, il main deve stampare a video il valore del massimo trovato.
    li a7, 1
    ecall
    li a7, 10
    ecall
    
massimo:
    lw t0, 0(a0) # carica il primo valore come massimo iniziale
    li t3, 1
    addi a0, a0, 4 #parto dal secondo valore
ciclo:
    lw t1, 0(a0)
    bgt t0, t1, skip
    mv t0, t1 #t0 inizialmente è il massimo
skip:
    addi t3, t3, 1
    addi a0, a0, 4
    bne t3, a1, ciclo
    mv a0, t0
    jr ra