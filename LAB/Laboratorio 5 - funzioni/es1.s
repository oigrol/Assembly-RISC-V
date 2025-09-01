.equ '*', 42
.equ '\n', 10

.text
main:
    jal stampaTriangolo 
    jal stampaQuadrato
    li a7, 10
    ecall
    
stampaTriangolo:
    li t0, 1 #num iniziale asterischi
    li t2, 9 #num finale asterischi -> lato triangolo N
    li a7, 11 #print char
ciclo_righe_tr:
    li a0, '*'
    li t1, 0 #count colonne
ciclo_colonne_tr:
    ecall #stampa *
    addi t1, t1, 1
    bne t1, t0, ciclo_colonne_tr
    li a0, '\n'
    ecall
    addi t0, t0, 1 #per ogni riga aumentano il numero di *
    bne t0, t2, ciclo_righe_tr #se avrei 9 asterischi mi fermo -> lato max = 8
    jr ra
    
stampaQuadrato:
    li t0, 0 #indice riga
    li t2, 8
    li a7, 11
ciclo_righe_quad:
    li a0, '*'
    li t1, 0 #indice colonna
ciclo_colonne_quad:
    ecall #stampa *
    addi t1, t1, 1
    bne t1, t2, ciclo_colonne_quad
    li a0, '\n' #ho fatto la riga di 8 * -> vado a capo
    ecall
    addi t0, t0, 1
    bne t0, t2, ciclo_righe_quad
    jr ra