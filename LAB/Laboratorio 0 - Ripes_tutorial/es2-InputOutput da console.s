#INPUT/OUTPUT DA CONSOLE
#Il programma:

#Chiede all'utente di inserire due cifre (da 0 a 9).
#Le legge dalla console (tramite ecall).
#Converte i caratteri ASCII in numeri.
#Somma i due numeri.
#Stampa il risultato.
#Termina l'esecuzione.

#ATT: per le system calls (ecall) vedi da help->system calls->numero del comando che voglio eseguir
    .data # contiene le stringhe che verranno stampate poi a schermo
msg1: .string "Introduci il primo valore (una cifra sola): "
msg2: .string "Introduci il secondo valore (una cifra sola): "
msg3: .string "La somma dei due valori ? "
    .bss #riserva due byte in memoria(buffer) per memorizzare l'input utente
buffer: .zero 2

    .text
main: #primo valore
    li a7, 4 # ecall 4 (print_str, codice system call) -> specifica la syscall print_str ##pseudo-instruction: load immediate -> inizializza registro con costante == addi a7,zero,4
    la a0, msg1 #argomento: stringa -> copia l'indirizzo della stringa msg1 nel registro a0 ##pseudo-instruction: load immediate address -> auipc a0, ((msg-.) + 0x00000800) >> 12 /n addi a0,a0, ((msg-(.-4)) & 0x00000fff)
    ecall #stampa la stringa -> stampa il messaggio ##environment call -> system call -> richieste fatte da utente (privilegi inferiori) per eseguire codice con kernel (privilegi superiori)
    #fino a qui stampa: Introduci il primo valore (una cifra sola): 
    
    ### Leggere input da tastiera in RISC-V.
    #in a7 metto il codice della syscall che voglio chiamare
    li a7, 63 #ecall 63 (read from a file descriptor into a buffer) 
    li a0, 0 #file descriptor 0: standard input (stdin)
    la a1, buffer
    li a2, 2 #2 ? il massimo numero di caratteri da leggere lettera+'/0'
    ecall #legge la stringa
    
    ### Convertire caratteri ASCII in numeri.
    ##convertire valore da ASCII a numero
    lb a0, 0(a1) #carica il primo byte letto da buffer in a0 -> carica valore ASCII letto in a0
    addi t0, a0, -48 #48 e' il codice ASCII di '0' -> converte ASCII in numero sottraendo '0' (ASCII 48) -> sottrae 48 per ottenere il numero corrispondente (es: '5' (ASCII 53) - 48 = 5)
    
    #
    
    #Stampare il secondo messaggio e leggere il secondo valore
    #secondo valore
    li a7, 4 # ecall 4 (print_str)
    la a0, msg2 # argomento: stringa
    ecall # stampa la stringa
    #qui stampa: Introduci il secondo valore (una cifra sola):
    
    li a7, 63 # ecall 63 (read) -> specifica syscall read per leggere input da tastiera
    li a0, 0 #file descriptor 0: standard input (stdin) -> indica che si sta leggendo da stdin
    la a1, buffer #indirizzo del buffer dove salvare l'input (valore letto)
    li a2, 2 # massimo numero di caratteri da leggere 2 (compreso anche \n)
    ecall #legge la stringa ##legge il secondo valore e lo salva in buffer
    
    ##convertire secondo valore da ASCII a numero
    lb a0, 0(a1)
    addi t1, a0, -48
    
    #t0 contiene primo valore, t1 il secondo
    
    #Stampare il messaggio del risultato
    li a7, 4 # ecall 4 (print_str)
    la a0, msg3 # argomento: stringa
    ecall # stampa la stringa
    #qui stampa: La somma dei due valori ?
    
    #
    
    ### Effettuare una somma e Stampare il risultato
    li a7, 1 # ecall 1 (print_int) -> codice syscall
    add a0, t1, t0 # somma degli operandi -> somma i due numeri e mette il risultato in a0
    ecall #stampa il valore intero / risultato
    
    #
    
    #Terminare il programma
    li a7, 10 # syscall per terminare il programma
    ecall # programma termina / si chiude