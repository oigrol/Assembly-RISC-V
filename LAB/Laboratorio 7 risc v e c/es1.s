.equ '1', 48
.equ '\n', 10

#Usa .data quando vuoi dare un valore iniziale a una variabile o riservare memoria con valori noti.
#msg:    .asciiz "Hello, world\n"   # Stringa gi? inizializzata
#val:    .word 42                   # Numero inizializzato a 42
#a:      .byte 0                    # Singolo byte inizializzato a 0

#Usa .bss quando vuoi solo riservare spazio, ma non ti interessa il valore iniziale (sar? zero di default, o undefined a seconda dell'ambiente).
#buffer: .space 64     # Riserva 64 byte
#temp:   .space 1      # Riserva 1 byte (es: per leggere un char)

#.space N
#Riserva N byte di memoria.
#Il contenuto ? indefinito (dipende dall?ambiente, pu? essere zero o spazzatura).
#Pi? "generico", pensato solo per dire ?mi serve spazio?.
#Spesso usato in .bss. -> lascia memoria ?sporca?
#buffer: .space 16   # riserva 16 byte, contenuto non garantito

#.zero N
#Riserva N byte e li inizializza a zero.
#? pi? ?forte? di .space: dice esplicitamente voglio N byte a zero.
#Pu? essere usato anche in .data, ma ha senso in .bss se vuoi essere sicuro che la memoria parta a zero.
#buffer: .zero 16   # riserva 16 byte e li azzera

.bss
a: .zero 2
b: .zero 2
c: .zero 2

.data
output1: .string "Inserire a:\n"
output2: .string "Inserire b:\n"
output3: .string "Inserire c:\n"
risultato: .string "Il numero di soluzioni totali e: \n"

.text
main:
    la a0, output1
    li a7, 4
    ecall
    li a7, 63
    li a0, 0
    la a1, a
    li a2, 2
    ecall
    lb t0, 0(a1) #att: 1(a1) conterr? \n -> sporca buffer
    addi t0, t0, -'1'
    li a7, 1
    add a0, zero, t0
    ecall

    la a0, output2
    li a7, 4
    ecall
    li a7, 63
    li a0, 0
    la a1, b
    li a2, 2
    ecall
    lb t1, 0(a1)
    addi t1, t1, -'1'
    li a7, 1
    add a0, zero, t1
    ecall
    
    la a0, output3
    li a7, 4
    ecall
    li a7, 63
    li a0, 0
    la a1, c
    li a2, 2
    ecall
    lb t2, 0(a1)
    addi t2, t2, -'1'
    li a7, 1
    add a0, zero, t2
    ecall
    
    #? Usa mv (move) se vuoi copiare il contenuto di un registro: (non li, non lb richiede un offset + base (cio? un indirizzo di memoria) -> es:lb t0, 0(a0)   # Carica 1 byte dall'indirizzo contenuto in a0, non lw Stesso problema ->lw t0, 0(a0)   # Carica 4 byte (word) dall'indirizzo contenuto in a0)
    mv a0, t0 #a
    mv a1, t1 #b
    mv a2, t2 #c
    jal numSoluzioniReali
    mv t0, a0
    la a0, risultato
    li a7, 4
    ecall
    
    mv a0, t0    
    li a7, 1
    ecall
    li a7, 10
    ecall
    
.globl numSoluzioniReali
numSoluzioniReali:
    # parametri in input: a0 = a, a1 = b, a2 = c
    # valore resistuito in a0: numero di soluzioni reali
    #b^2 - 4ac
    li t3, 4
    mul a1, a1, a1 #b^2
    mul a0, a0, a2 #ac
    mul a0, a0, t3 #4ac
    sub a1, a1, a0 #b^2 - 4ac
    beq a1, zero, one_sol
    slt t3, a1, zero #se delta minore 0 salva 1 in t3, altrimenti 0 (? maggiore o uguale (gi? fatto))
    bne t3, zero, no_sol #se non ? 0, allora ? 1 -> delta minore di 0 -> no sol
    #altrimenti 2 sol
    li a0, 2
    jr ra
    
one_sol:
    li a0, 1
    jr ra
    
no_sol:
    li a0, 0
    jr ra