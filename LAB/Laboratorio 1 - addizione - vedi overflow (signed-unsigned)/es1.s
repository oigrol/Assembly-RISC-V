#Obiettivi esercizi primo lab
#Assegnazione di valori a registri e in memoria
#Operazioni aritmetiche: ADD e SUB
#Verifica dell’overflow con segno/senza segno
#Istruzioni di salto condizionato

#inizializzo in memoria variabili di tipo byte
.data
n1: .byte 10
n2: .byte 0b10 #2 in binario
n3: .byte 0x10 #16 in esagesimale

#definisco la variabile di tipo byte non inizializzata
.bss
res: .zero 1 #.zero = non inizializzata - 1 = dimensione buffer

.text #qui iniziano istruzioni
main:
    la t0, n1 #t0 punta a n1
    lb t1, 0(t0) #carico in t1 il contenuto di t0 al primo offset

    la t0, n2 #t0 punta a n2
    lb t2, 0(t0) #carico in t2 il contenuto di t0 al primo offset
    sub t1, t1, t2 # t1 = n1-n2
    
    la t0, n3 #t0 punta a n3
    lb t2, 0(t0) #carico in t2 il contenuto di t0 al primo offset
    #infatti non c'e bisogno che utilizzo anche t3, posso dimenticare t2 e sovrascriverlo
    add t1, t1, t2 # t1 = t1+n3
    
    la t0, res #t0 punta a res
    sb t1, 0(t0) #carico il valore di t1 in res(puntato da t0)
    
    li a7, 10
    ecall