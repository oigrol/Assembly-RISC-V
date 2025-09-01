.equ r, 4
.equ c, 6
.equ dim_r, c*4
.equ dim_tot, dim_r*4

.data
tabella: .word 154, 123, 109, 86, 4, 0, 412, -23, -231, 9, 50, 0, 123, -24, 12, 55, -45, 0, 0, 0, 0, 0, 0, 0

#Implementare un programma che scriva la
#somma di ciascuna riga e colonna
#rispettivamente nell’ultima colonna e riga.

.text
main:
    la t0, tabella
    li t5, c #num colonne
    li t6, r #num righe

#sommo righe
li t1, 1 #conta righe
ciclo_rig: 
    li t2, 1 #conta colonne
    li t3, 0 #tiene conto della somma
ciclo_col:
    lw t4, 0(t0)
    add t3, t3, t4
    addi t0, t0, 4
    addi t2, t2, 1
    blt t2, t5, ciclo_col # mi fermo all'ultima colonna
    sw t3, 0(t0)
    addi t0, t0, 4
    addi t1, t1, 1
    blt t1, t6, ciclo_rig

#sommo colonne -> mi trovo nell'ultima riga
li t1, 0 #conta colonne
ciclo_col2: 
    la t0, tabella #aggiornata
    slli t3, t1, 2 #molt per 4 ->0 prima colonna, 4 seconda colonna, 8 terza colonna, 12 quarta colonna, ... fino a 2^5=32
    add t0, t0, t3 #t0 contiene l'indirizzo del primo elemento della colonna
    li t2, 1 #conta righe
    li t3, 0 #tiene conto della somma
ciclo_rig2:
    lw t4, 0(t0)
    add t3, t3, t4
    addi t0, t0, dim_r #iniz sommo tutta la prima colonna (primi elementi delle righe)
    addi t2, t2, 1
    blt t2, t6, ciclo_rig2 # mi fermo all'ultima riga
    sw t3, 0(t0)
    addi t0, t0, 4
    addi t1, t1, 1
    blt t1, t5, ciclo_col2
 
    li a7, 10
    ecall
    