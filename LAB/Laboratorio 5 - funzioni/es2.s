.equ '*', 42
.equ '\n', 10
.equ '0' 48
.equ '9' 57

.bss
input: .zero 1 #singolo carattere

.data
output: .string "Inserire dimensione lato: \n"

.text
main:
    jal leggiNumero #in a0 e salvato il numero -> dim lato
    mv s0, a0
    jal stampaTriangolo 
    mv a0, s0
    jal stampaQuadrato
    li a7, 10
    ecall
    
leggiNumero:
    li a7, 4
    la a0, output
    ecall
    li a7, 63
    li a0, 0
    la a1, input
    li a2, 1
    ecall
    lw t1, 0(a1)
    addi t1, t1, -'0'
    mv a0, t1 #a0 contiene l'intero
    jr ra
    
stampaTriangolo:
    li t0, 1 #num iniziale asterischi
    addi t2, a0, 1 #num finale asterischi -> lato triangolo N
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
    mv t2, a0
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