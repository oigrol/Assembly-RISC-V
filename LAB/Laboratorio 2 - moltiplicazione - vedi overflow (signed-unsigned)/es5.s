.equ '\n', 10
.equ '0', 48
.equ '9', 57
.equ '+', 43
.equ '-', 45

.data
mess_input: .string "Inserire stringa numerica:\n"
mess_corretto: .string "Hai inserito un numero corretto!\n"
mess_errore: .string "La stringa inserita non rappresenta un numero valido"
mess_noinput: .string "Non e stato inserito alcun numero!\n"
mess_overflow: .string "Il numero non e rappresentabile su 4 byte in binario puro -> genera overflow!\n"

.bss
carattere: .zero 1

.text
main:
    #stampa messaggio di input
    la a0, mess_input
    li a7, 4
    ecall
    
    #leggo carattere per carattere in loop
    li a7, 63 #legge in input una stringa
    la a1, carattere
    li a2, 1
    li a0, 0
    ecall
    
    #il primo carattere introdotto dall'utente deve esssre '+' o '-'
    lb t1, 0(a1)
    li t2, '+'
    li s0, 1 # s0 memorizza il segno: 1 se positivo, -1 se negativo
    beq t1, t2, operazione
    li t2, '-'
    bne t1, t2, errore
    li s0,-1 #negativo    
    
operazione:
    mv t0, zero #num caratteri letti
    mv t3, zero #t3 = 0 -> indica posizione decimale
    li t4, 10 #t4 = 10 -> costante moltiplicativa per shift posizione decimale a sx
loop:
    li a0, 0 #modalità read
    #a0 è inizializzato ad ogni iterazione perché è modificato dalla ecall
    ecall #legge carattere corrente
    #verifico se numero valido
    lb t1, 0(a1)
    li t2, '\n'
    beq t1, t2, fine_stringa
    li t2, '0'
    blt t1, t2, errore #se num < 0 non valido
    li t2, '9'
    bgt t1, t2, errore #se num > 9 non valido
    #altrimenti numero valido
    
    #lo trasformo in numero decimale sottraendo codice ASCII '0
    #verfico overflow signed
    mulhu t5, t3, t4 #i*10, dove i e la pos. decimale -> verifica overflow
    bne t5, zero, overflow #se != 0 overflow
    mul t3, t3, t4 #se non c'e overflow -> indichera shift per pos. decimale
    addi t1, t1, -'0' #non è possibile fare sub t1, t1, '0' -> ottengo numero decimale
    #metto numero decimale in posizione decimale corretta in ordine -> unità decine centinaia... e poi sommo l'ultima unita
    add t3, t3, t1 #es: 0+numero -> 10+numero -> ...
    #verifico overflow unsigned -> se somma mi da numero minore dell'addendo overflow
    bltu t3, t1, overflow
    #incremento cifre contate e proseguo loop con prosisma cifra    
    addi t0, t0, 1
    j loop
    
overflow:
    li a7, 4
    la a0, mess_overflow
    ecall
    j fine
    
errore:
    li a7, 4
    la a0, mess_errore
    ecall
    j fine
    
fine_stringa:
    #se contatore caratteri = 0 -> stringa vuota
    beq t0, zero, no_input 
    #else -> numero valido
    # aggiunge il segno -> moltiplico per s0, 1 se +, -1 se - e verifico se overflow
    mulhsu t5, s0, t3 #signed * unsigned -> verifica segno finale
    mul t3, t3, s0 #numero con segno
    # controlla se il numero è rappresentabile in Ca2
    li t0, 31 #i più alti 33 bit devono essere bit segno + estensione
    sra t0, t3, t0 #shift a dx -> t0 contiene segno reale
    #verifico che estensione segno e segno reale coincidono, altrimenti overflow
    bne t0, t6, overflow # se segno non coincide overflow
    
    la t0, carattere
    sw t3, 0(t0)
    #Il numero introdotto in input deve essere memorizzato in una variabile word se
    #possibile oppure un opportuno messaggio deve indicare che il numero è troppo grande.
    li a7, 4
    la a0, mess_corretto
    ecall
    j fine
    
no_input:
    li a7, 4
    la a0, mess_noinput
    ecall
    
fine:
    li a7, 10
    ecall
    
#Per convertire una sequenza di caratteri in un intero
#si utilizza un ciclo. Dopo aver inizialmente azzerato un
#registro accumulatore, ad ogni iterazione:
#1.l’ultimo carattere letto è convertito in intero sottraendo al
#suo codice ASCII il valore ‘0’
#2.il valore nell’accumulatore è moltiplicato per 10
#3.si somma il valore calcolato all’accumulatore.

#Si noti che le operazioni ai punti 2 e 3 possono dare
#un overflow. In questo caso il programma deve
#stampare un opportuno messaggio.