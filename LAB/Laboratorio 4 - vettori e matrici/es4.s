.equ r, 4 #4 righe
.equ c, 4 # 4 colonne
.equ dim_vet, r*4 #ogni riga ha 4 colonne da 4 byte (sono word) -> quindi ogni riga ha dimensione 4*4 = 16 byte
.equ dim_matr, dim_vet*4

.data
vet1: .word 12, 56, 1, -5
vet2: .word -51, 11, 0, 4
matr: .zero dim_matr #in totale mi servono 4 righe da 16 byte(4 elementi ognuna)
overflow: .string "overflow:"
spazio: .string " "

.text
main:
    la s0, matr
    la s3, vet1 #indirizzo vettore colonna
    la s4, vet2 #indirizzo vettore riga
    la s1, dim_vet
    la s2, dim_matr
    mv t1, s3
    
    li t4, 0 #contatore elementi totali -> anche per posizione risultati in matrice
#ciclo ogni singolo elemento di colonna con tutti gli elementi di riga e li inserisco ogni 4 byte della matrice
ciclo_col: 
    #esternamente ciclo piu lungo
    lw t6, 0(t1) #x1 iniz.
    li t3, 0 #contatore per le singole righe
    mv t2, s4
ciclo_rig:
    #internamente ciclo piu corto
    lw t5, 0(t2) #y1,y2,y3,y4
    mulh s5, t5, t6 #calcola 32 bit alti -> se diversi da 0 overflow
    mul t5, t5, t6 #x1*y1, x1*y2, x1*y3, x1*y4...
    srai s6, t5, 31 # bit di segno -> prende i 32 bit piu alti
    beq s6, s5, no_over # se segno ? parte alta ? overflow
over:
    li a7, 4
    la a0, overflow
    ecall
no_over:
    sw t5, 0(s0)
    li a7, 1
    lw a0, 0(s0)
    ecall
    li a7, 4 #stampa spazio
    la a0, spazio 
    ecall

    addi s0, s0, 4
    addi t2, t2, 4 #da y1, vado a y2...
    addi t3, t3, 4 #quando arriva a 16 stop ciclo interno
    #solo quando ho superato la dimensione della riga 'dim_vet' allora ho moltiplicato tutti i suoi elementi
    blt t3, s1, ciclo_rig
    addi t1, t1, 4
    add t4, t4, t3 #conta in totale quanti byte di elementi ho inserito fin'ora
    # Dopo ogni riga
    li a7, 11
    li a0, 10  # newline (\n)
    ecall
    #solo quando ho superato la dimensione totale della matrice 'dim_matr' allora ho terminato
    blt t4, s2, ciclo_col 
 

li a7, 10
ecall

#non ho overflow nel mio caso