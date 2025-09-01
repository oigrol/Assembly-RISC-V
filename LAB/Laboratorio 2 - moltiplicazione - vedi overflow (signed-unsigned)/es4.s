#Moltiplicare il numero attuale per 10 è una tecnica comune per costruire un numero intero a partire dai suoi singoli cifre, specialmente quando si leggono i caratteri da un input. Ecco perché funziona:

### Costruzione di un numero intero

#Quando leggi un numero in forma di stringa, ad esempio "123", i caratteri '1', '2' e '3' devono essere combinati per formare il numero intero 123. La moltiplicazione per 10 serve a "spostare" il numero esistente a sinistra, creando spazio per la nuova cifra.

#### Esempio passo-passo

#1. **Inizio**: Supponiamo che `t1` (il numero costruito) inizi a 0.
   
#2. **Leggi il primo carattere**: 
#   - Leggi '1'.
#   - Converti '1' in un numero: `1 - '0' = 1`.
#   - Moltiplica `t1` per 10: `0 * 10 = 0`.
#   - Aggiungi il nuovo digit: `0 + 1 = 1`. Ora `t1` è 1.

#3. **Leggi il secondo carattere**: 
#   - Leggi '2'.
#   - Converti '2' in un numero: `2 - '0' = 2`.
#   - Moltiplica `t1` per 10: `1 * 10 = 10`.
#   - Aggiungi il nuovo digit: `10 + 2 = 12`. Ora `t1` è 12.

#4. **Leggi il terzo carattere**: 
#   - Leggi '3'.
#   - Converti '3' in un numero: `3 - '0' = 3`.
#   - Moltiplica `t1` per 10: `12 * 10 = 120`.
#   - Aggiungi il nuovo digit: `120 + 3 = 123`. Ora `t1` è 123.

### Perché funziona

#La moltiplicazione per 10 sposta ogni cifra esistente a sinistra, creando spazio per la nuova cifra che stai aggiungendo. Questo è simile a come funzionano i numeri in base 10:

#- Ogni cifra in un numero rappresenta una potenza di 10. 
#- La cifra più a destra rappresenta le unità (10^0), la successiva a sinistra rappresenta le decine (10^1), e così via.

### Conclusione

#Quindi, moltiplicare il numero attuale per 10 è essenziale per costruire correttamente il numero intero a partire dai suoi caratteri, assicurando che ogni cifra venga posizionata nel posto giusto nel numero finale.

.equ '\n', 10
.equ '0', 48
.equ '9', 57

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
    
    #lo trasformo in numero decimale sottraendo codice ASCII '0'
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