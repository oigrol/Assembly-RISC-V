#Il controllo dell’overflow nella somma tra interi signed è un po’ diverso rispetto a quello tra unsigned, perché bisogna considerare il segno del risultato rispetto agli operandi.
#in RISC-V overflow tra signed si verifica se:
#Due numeri positivi danno un risultato negativo ? overflow positivo
#Due numeri negativi danno un risultato positivo ? overflow negativo
#es:  
# Controllo overflow signed:
# Se t1 > 0 && t2 > 0 && t3 < 0 -> overflow
# Se t1 < 0 && t2 < 0 && t3 > 0 -> overflow

#per stampare 'a capo' dare dimensione: 
.equ '\n' 10

#Siano inizializzate in memoria le seguenti variabili di tipo word:
.data
op1: .word 0x50000000
op2: .word 0x60000000
op3: .word 0x70000000
overflow_message: .string "\nIl risultato della somma tra signed ha subito un overflow!\n"

#Si modifichi l’esercizio 3 considerando le variabili come signed.
#Nota: l’unica modifica riguarda il controllo dell’overflow nella somma fra numeri signed.
.text
main:
    la t0, op1
    lw t1, 0(t0)
    la t0, op2
    lw t2, 0(t0)
    add t3, t1, t2 #op1+op2
    #RISULTATO CORRETTO -> NO OVERFLOW
    
    #salva risultato in registro e visualizza risultato
    li a7, 1 #stampa somma a video #syscall 1 considera valore intero di a0 come signed
    #Tuttavia, se avessi usato syscall a7=36 -> unsigned
    #0xB0000000 in decimale unsigned ?: 2,956,301,312 (unsigned)
    #Ma in signed a 32 bit: 0xB0000000 = -1328758784 (signed)
    mv a0, t3 #salva valore di t3 in a0 -> Copy Register (p) -> a0 = t3
    ecall    
        
    #per stampare un ritorno a capo -> aggiungi .equ in alto
    li a7, 11 #print char
    li a0, '\n'
    ecall
        
    #se non c'e stato overflow proseguo eseguendo la seconda somma
    #altrimenti stampo messaggio di errore -> c'e stato overflow
    #se op2<0 setta t4 a 1 -> Verifica se t2 è negativo
    #se (op1+op2) < op1 setta t5 a 1 -> Verifica se il risultato della somma (t3) è minore del primo operando t1
    #se sia t4 sia t5 sono a 1 c'e stato overflow
    #ovvero: - Se t2 < 0 (quindi t4 = 1) e t3 < t1 (quindi t5 = 1): ? no overflow
    #        - Se t2 > 0 (t4 = 0) e t3 > t1 (t5 = 0) ? no overflow
    #altrimenti se operando da sommare e negativo, ma somma e positiva allora c'e overflow
    slti t4, t2, 0 #t4 = 1 se t2 < 0 (cioè se t2 è negativo)
    slt t5, t3, t1 # t5 = 1 se t3 < t1
    beq t4, t5, seconda_somma #t4 == t5 ? tutto ok, altrimenti overflow!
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
    li a7, 1 #con 1 stampo signed
    mv a0, t4 #a0 contiene nuova somma
    ecall
    
    # controlla se si è verificato un overflow 
    #se risultato tra signed maggiore di operando ok concludo programma
    #altrimenti proseguo e stampo messaggio di errore overflow
    slti t5, t2, 0
    slt t6, t4, t3
    beq t5, t6, fine
    #else
    li a7, 4 #stampa stringa -> in a0 inserisco stringa
    la a0, overflow_message
    ecall
    
fine:
    li a7, 10
    ecall
    
#Nel caso di numeri con segno (signed), l'overflow si verifica quando il risultato non rientra nel range rappresentabile da un intero a 32 bit con segno, cioè:
# Range signed a 32 bit:
#da -2³¹ (-2.147.483.648)
#a +2³¹ - 1 (+2.147.483.647)

#COME RILEVARE OVERFLOW

#con confronti logici
# Controlla se t1 e t2 hanno stesso segno
#xor t4, t1, t2         # t4 = t1 ^ t2 ? 0 se stessi segni
#bltz t4, no_overflow   # se segni diversi, no overflow
# Controlla se t3 ha segno diverso da t1 (o t2)
#xor t5, t1, t3         # t5 = t1 ^ t3
#bgez t5, no_overflow   # se stesso segno ? ok
                      # se segno diverso ? overflow
                      
#metodo piu semplice -> usato da me
#add t3, t1, t2
#slti t4, t2, 0         # t4 = 1 se t2 < 0
#slt  t5, t3, t1        # t5 = 1 se t3 < t1
#beq t4, t5, no_overflow
# Se non sono uguali -> overflow
#li a7, 4
#la a0, overflow_message
#ecall
#Se t2 è positivo e t3 < t1, c'è overflow
#Se t2 è negativo e t3 > t1, c'è overflow
#Solo se t2 e il confronto con t1 danno lo stesso "verso", siamo tranquilli

#si verifica overflow signed se
#Operando 1	Operando 2	Risultato atteso	Se il risultato è...	?? Overflow
#Positivo	Positivo	Positivo grande	Negativo	? SÌ
#Negativo	Negativo	Negativo grande	Positivo	? SÌ
#Positivo	Negativo	Intermedio	Di qualunque segno	? NO

#REGOLA
#Overflow signed ? op1 e op2 hanno lo stesso segno E il risultato ha segno diverso
