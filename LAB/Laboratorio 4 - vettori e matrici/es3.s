.equ '1', 49

.data
opa: .word 2043
opb: .word 5
res: .zero 4 #4 byte
scelta: .string "Scegli operazione da eseguire (1 somma, 2 differenza, 3 moltiplicazione, 4 divisione):\n"
input: .zero 2 #2 byte -> carattere numero ASCII + '\0'
err: .string "Scelta non valida\n"

.text
main:
    li a7, 4
    la a0, scelta
    ecall
    li a7, 63
    li a0, 0
    la a1, input #indirizzo buffer
    li a2, 2 #num caratteri da leggere
    ecall
    #a0 contiene num caratteri letti o errore
    lb t0, 0(a1)
    #t0 contiene un carattere fra '1', '2', '3', '4'
    addi t0, t0, -'1' #converto da ASCII a intero 
    li t4, 0
    li t5, 3
    #se il comando non è nel range (0,3) -> errore
    blt t0, t4, errore
    bgt t0, t5, errore
    la t4, opa
    lw t4, 0(t4)
    la t5, opb
    lw t5, 0(t5)
    la t6, res
    slli t0, t0, 2 #moltiplico per 4
    #0*4 somma, 1*4 diff, 2*4 molt, 3*4 div
    la t1, tabella
    add t2, t0, t1 #in t2 salvo l'indirizzo dell'elemento t0 =comando (0,4,8,12) dell'array tabella t1
    lw t3, 0(t2) #t3 contiene il comando corretto preso da 2
    jr t3 #vado al comando contenuto in t3
    
somma:
    add t4, t4, t5
    j stampa
sottrazione:
    sub t4, t4, t5
    j stampa
moltiplic: 
    mul t4, t4, t5
    j stampa
divisione:
    div t4, t4, t5
    j stampa
    
stampa:
    li a7, 1
    la t5, res
    sw t4, 0(t5)
    lw a0, 0(t5)
    ecall
    j fine
    
errore: 
    li a7, 4
    la a0, err
    ecall

fine: 
    li a7, 10
    ecall
    
# la jump table è dichiarata dopo il codice perché le etichette somma, sottrazione,
# moltiplic, divisione devono già essere definite
.data
tabella: .word somma, sottrazione, moltiplic, divisione

#Occorre implementare un costrutto switch = ho usato una tabella di jump e un'unica istruzione di salto incondizionato
#anzichè operazioni di compare e salti condizionati a blocchi di istruzioni