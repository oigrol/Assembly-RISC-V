#per stampare 'a capo' dare dimensione: 
.equ '\n' 10

#Siano inizializzate in memoria le seguenti variabili di tipo word:
.data
op1: .word 0x50000000
op2: .word 0x60000000
op3: .word 0x70000000
overflow_message: .string "\nIl risultato della somma tra unsigned ha subito un overflow!\n"

#Considerando tutte le variabili come unsigned, si calcoli la somma di op1 e op2 salvandola in un registro e visualizzandola a video
#Il valore visualizzato a video è corretto?
.text
main:
    la t0, op1
    lw t1, 0(t0)
    la t0, op2
    lw t2, 0(t0)
    add t3, t1, t2 #op1+op2
    #RISULTATO CORRETTO -> NO OVERFLOW
    
    #salva risultato in registro e visualizza risultato
    li a7, 36 #stampa somma a video
    #Tuttavia, se avessi usato system call con a7 = 1 per stampare un intero, l'interprete avrebbe considerato il valore di a0 come _signed_**, quindi:
    #0xB0000000 in decimale unsigned è: 2,956,301,312 (unsigned)
    #Ma in signed a 32 bit: 0xB0000000 = -1328758784 (signed)
    #devo usare syscall 36 per stampare valore unsigned
    mv a0, t3 #salva valore di t3 in a0 -> Copy Register (p) -> a0 = t3
    ecall    
    #0x50000000 + 0x60000000 = 0xB0000000
    #Questa è una somma tra interi unsigned a 32 bit. Il risultato è ancora entro il range rappresentabile da un intero unsigned (0 a 0xFFFFFFFF), quindi non c'è overflow a livello binario.
    
    #per stampare un ritorno a capo -> aggiungi .equ in alto
    li a7, 11 #print char
    li a0, '\n'
    ecall
        
    #essendo una somma tra numeri unsigned mi basta verificare che il risultato sia maggiore di uno dei due operandi (trattati come unsigned)
    #se maggiore proseguo eseguendo la seconda somma
    #se non lo è stampo messaggio di errore -> c'e stato overflow
    bgtu t3, t1, seconda_somma
    #bgtu, che confronta come unsigned, permette di rilevare overflow
    #ancora meglio: bltu t3, t1 -> t3 < t2, il che è sintomo diretto di overflow in somma unsigned
    #else
    li a7, 4
    la a0, overflow_message #per le stringhe devo caricare indirizzo primo carattere
    ecall
    
seconda_somma:
    la t0, op3
    lw t2, 0(t0)
    add t4, t3, t2
    #RISULTATO NON CORRETTO -> OVERFLOW

    #stampo risultato a video
    li a7, 36 #con 36 stampo unsigned
    mv a0, t4 #a0 contiene nuova somma
    ecall
    
    #In caso di overflow nella somma tra unsigned, visualizzare un opportuno messaggio di errore
    #se risultato tra unsigned maggiore di operando ok concludo programma
    #altrimenti proseguo e stampo messaggio di errore overflow
    bgtu t4, t3, fine
    #else
    li a7, 4 #stampa stringa -> in a0 inserisco stringa
    la a0, overflow_message
    ecall
    
fine:
    li a7, 10
    ecall
    
#In alternativa, un modo ancora più chiaro e sicuro per controllare overflow tra unsigned:
#in seconda somma:
    #bltu t4, t3, overflow_2
    #j fine
#overflow_2:
    #li a7, 4
    #la a0, overflow_message
    #ecall

#COME RILEVARE OVERFLOW
#t1 + t2 overflowa se il risultato è minore di uno degli addendi, a causa del wrapping
#1 - 0x50000000 + 0x60000000 = 0xB0000000 ? NO overflow ? stampa 2956301312

#2 - 0xB0000000 + 0x70000000 = 0x120000000 ? overflow! (supera gli 8 bit rappresentabili da 0xFFFFFFFF) ? risulta 0x20000000 = 536870912