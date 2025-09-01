# ES. 2 Lab. 0 Ricerca del valore minimo (1)
#?Il programma:

#Chiede all'utente di inserire 5 numeri (da 0 a 9).
#Memorizza i numeri in un array (vettore).
#Visualizza tutti i numeri inseriti.
#Calcola il valore minimo tra i numeri.
#Stampa il minimo trovato.
#Termina l'esecuzione.

    .data #sezione che contiene i messaggi da stampare
message_in: .string "Inserire 5 numeri (di una cifra ciascuno)\n"
message_out: .string "I numeri inseriti sono: "
message_min: .string "\nIl valore minimo e': "
separatore: .string ", "

    .bss # riserva memoria senza inizializzarla
buffer: .zero 2 # riserva 2 byte per leggere input (compresa newline \n)
vettore: .zero 5 # riserva 5 byte per memorizzare i 5 numeri in array

    .text
    #stampa messaggio di input inserire 5 numeri
    #Stampare il messaggio di input
main: la a0, message_in # Carica l'indirizzo del messaggio in a0.
    li a7, 4 #syscall 4 per stampare stringhe
    ecall #esegue la stampa: Inserire 5 numeri (di una cifra ciascuno)
    
    #leggere i numeri da stdin / input
    la t0, vettore #carica indirizzo dall'array vettore
    li t1, 5 #contatore numeri da leggere (5 in totale)
    li a7, 63 # syscom ecall 63 (read) -> leggere da input
    la a1, buffer # indica dove salvare input
    li a2, 2 # massimo numero di caratteri da leggere (puo' leggere max 2 caratteri: numero + newline)
    
    #loop di lettura
lettura: li a0, 0 # file descriptor 0: standard input (stdin)
    ecall #legge input
    lb a0, 0(a1) # carica il valore letto dal buffer
    #Conversione ASCII a Numero
    addi a0, a0, -48 # 48 ? il codice ASCII di '0' -> Converte il valore da ASCII a numero.
    sb a0, 0(t0) #memorizza / salva il numero convertito nel vettore in pos i-esima di t0
    
    addi t0, t0, 1 #incrementa indirizzo del vettore
    addi t1, t1, -1 #decrementa contatore
    bne t1, x0, lettura #continua finche' t1 != 0 -> torna a lettura finch? non sono stati letti 5 numeri
    
    la a0, message_out # stampa i numeri letti / inseriti -> Stampa il messaggio I numeri inseriti sono:
    li a7, 4
    ecall
    
    #inizializza minimo e stampa primo numero
    la t0, vettore #carica l'indirizzo del vettore
    li t1, 4 #contatore per gli altri 4 numeri
    lb t2, 0(t0) # il minimo e' inizializzato con il primo valore / carica il primo numero come valore minimo iniziale
    
    li a7, 1 # ecall per print_int -> syscall per stampare intero
    mv a0, t2 #sposta il valore minimo in a0 per stamparlo
    ecall #stampa il primo numero
    
    #stampare e calcolare il minimo
scrittura: la a0, separatore 
    li a7, 4
    ecall #stampa il separatore ", "
    
    addi t0, t0, 1 # passa al numero successivo
    lb a0, 0(t0) # carica il numero corrente
    
    bgtu a0, t2, stampa # se a0 > t2, salta l'aggiornamento del minimo -> se il numero ? maggiore del minimo, non aggiorna t2
    mv t2, a0 # altrimenti aggiorna t2 con il nuovo valore minimo
    
    #stampare il numero
stampa: li a7, 1 # ecall per print_int
    ecall #stampa il numero corrente
    addi t1, t1, -1
    bne t1, x0, scrittura #continua finch? non ha stampato tutti i numeri, ovvero finch? t1 != 0
    
    #stampare il minimo
    la a0, message_min 
    li a7, 4
    ecall # stampa il messaggio: "il valore minimo ?: "
    
    li a7, 1
    mv a0, t2 #carica il valore minimo per stamparlo
    ecall #stampra il valore minimo
    
    #terminazione
    li a7, 10 #syscall 10 per terminare il programma
    ecall