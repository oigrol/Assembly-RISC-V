#Viene visualizzato un messaggio che chiede all'utente di inserire un numero.
#Il programma entra in un ciclo (loop) dove legge un carattere alla volta.
#Ogni carattere letto viene confrontato per verificare se è un numero (compreso tra '0' e '9') o se è un carattere di nuova linea (\n).
#Se il carattere è un numero, il contatore t0 viene incrementato.
#Se viene letto un carattere di nuova linea, il ciclo si interrompe e si verifica se sono stati letti caratteri.
#Se non è stato inserito alcun numero, viene visualizzato un messaggio appropriato. Se sono stati letti caratteri, viene visualizzato un messaggio di conferma.

.equ '\n', 10
.equ '0', 48
.equ '9', 57

.data
mess_input: .string "\nInserire stringa numerica:\n"
mess_corretto: .string "\nLa stringa inserita rappresenta un valore numerico valido!\n"
mess_errore: .string "\nLa stringa inserita non rappresenta un valore numerico valido!\n"
mess_noinput: .string "\nNon e stata inserita alcuna stringa!\n"

.bss
carattere: .zero 1 #carattere per carattere -> stringa di lunghezza indefinita -> buffer

.text
main:
    #stampa stringa input
    li a7, 4
    la a0, mess_input
    ecall
    
    #ricevi da stdin stringa e leggi carattere per carattere
    li a7, 63
    la a1, carattere
    li a2, 1
    mv t0, zero #conta caratteri letti, iniz. t0=0    
    #Ecco un riepilogo di alcune chiamate di sistema comuni e i valori corrispondenti per a0:
    #0: Leggi un carattere
    #1: Scrivi un carattere
    #4: Scrivi una stringa
    #10: Termina il programma
    
    #in a0 dopo l'ecall verrà salvato numero caratteri letti o -1 se carattere non valido
    
loop:
    li a0, 0 #voglio leggere sempre il carattere successivo, quindi ripristino a0 a 0
    ecall #leggo carattere
    #faccio tutte le verifiche se carattere valido o meno
    lb t2, 0(a1) 
    li t3, '\n'
    beq t2, t3, fine_stringa
    li t3, '0'
    blt t2, t3, not_valid #se cifra < 0 non valida
    li t3, '9'
    bgt t2, t3, not_valid #se cifra > 9 non valida
    #in tutti gli altri casi il carattere e una cifra valida -> incremento caratteri letti
    addi t0, t0,1
    j loop
    
fine_stringa:
    #se contatore caratteri letti >0 ok ho finito di leggere numero, altrimenti non e stato inserito alcun numero
    beq t0, zero, stringa_vuota
    li a7, 4
    la a0, mess_corretto
    ecall
    j fine
    
stringa_vuota:
    li a7, 4
    la a0, mess_noinput
    ecall
    j fine
    
not_valid:
    li a7, 4
    la a0, mess_errore
    ecall
    j fine
    
fine:
    li a7, 10
    ecall