#NOTA BENE: srli per non firmato e srai per firmato.
#Per simulare correttamente la divisione per 2, serve uno shift aritmetico.

#Ci sono quattro istruzioni per lo spostamento a destra. srl e srli riempiono i bit liberi con zeri. sra e srai eseguono l'estensione del segno, riempiendo i bit lasciati liberi con il bit più significativo (MSB).
#Quando l'MSB è 1, i numeri con segno sono negativi. Lo spostamento aritmetico riempie i bit liberi con 1, mentre gli spostamenti logici li riempiono con 0. I risultati sono drammaticamente diversi! Considerare il risultato come un numero con segno:
#La divisione è in genere lenta, anche su CPU con l'istruzione div. Lo spostamento a destra può aumentare significativamente le prestazioni quando si divide per potenze di due.
#Tuttavia, c'è una differenza: div arrotonda sempre verso lo zero, mentre srai arrotonda verso l'infinito negativo.

.data
op1: .word 0x12345678
op2: .word 0x00C0FFEE
op3: .word 0xBAADF00D
op4: .word 0xFEEDFACE
str_uguale: .string "Uguale!\n"
str_diversa: .string "Diversa!\n"

.text
main:
    li a7, 4
    li t2, 2
    
    la t0, op1
    lw t1, 0(t0)
    div t3, t1, t2
    srai t4, t1, 1
    la a0, str_uguale
    beq t3, t4, salto1
    la a0, str_diversa
salto1: ecall
    
    la t0, op2
    lw t1, 0(t0)
    div t3, t1, t2
    srai t4, t1, 1
    la a0, str_uguale
    beq t3, t4, salto2
    la a0, str_diversa
salto2: ecall
    
    la t0, op3
    lw t1, 0(t0)
    div t3, t1, t2
    srai t4, t1, 1
    la a0, str_uguale
    beq t3, t4, salto3
    la a0, str_diversa
salto3: ecall
    
    la t0, op4
    lw t1, 0(t0)
    div t3, t1, t2
    srai t4, t1, 1
    la a0, str_uguale
    beq t3, t4, salto4
    la a0, str_diversa
salto4: ecall

    li a7, 10
    ecall
    
#il 3 e il 4 essendo numeri negativi hanno come cifra più significativa 1
#e nel caso in cui facciamo uno shift a destra e c'è uno zero quello diventa un numero positivo
#e non abbiamo quindi fatto una divisione per 2 corretta

#?? Shift a destra (>>) con numeri signed
#Il comportamento dipende dal tipo di shift che la CPU o il linguaggio usa:
#Shift aritmetico (SAR, preserve sign bit) ? mantiene il segno:
#-5 >> 1 diventa -3 (in molti linguaggi moderni come C, Java, etc.)
#Shift logico (SHR, zero fill) ? non mantiene il segno:
#-5 >> 1 diventa un numero molto grande e positivo
#(perché lo considera come unsigned!)


#La divisione per 2 e lo shift a destra di una posizione (>> 1) non sempre danno lo stesso risultato, se i numeri sono considerati come signed (con segno, ad esempio in complemento a due).
#?? Differenze principali
#Divisione aritmetica (con segno):#Troncamento verso lo zero
#Shift a destra aritmetico (>> 1 su signed):#Arrotondamento verso il basso (cioè verso -8)
#?? Verifica
#? op1 = 305419896 (positivo)
#op1 / 2 = 152709948
#op1 >> 1 = 152709948
#?? uguale
#? op2 = 12648430 (positivo)
#op2 / 2 = 6324215
#op2 >> 1 = 6324215
#?? uguale
#?? op3 = -1163005939 (negativo)
#op3 / 2 = -581502969 ? troncamento verso zero
#op3 >> 1 = -581502970 ? arrotondamento verso -8
#?? diverso!
#?? op4 = -17958194 (negativo)
#op4 / 2 = -8979097
#op4 >> 1 = -8979097
#?? uguale, in questo caso
#Lo shift a destra di un intero con segno non sempre equivale alla divisione per 2.
#La differenza si verifica quando il numero è dispari e negativo.
#?? In particolare:
#op3 = -1163005939 è dispari e negativo ? shift ? divisione

#?? Se fai lo shift bitwise su un signed in modo logico...
#Supponiamo op3 = 0xBAADF00D (che è -1163005939 in decimale signed 32-bit)
#srl $t0, $t1, 1    # shift logico a destra
#?? Il bit di segno (MSB) viene azzerato ? risultato positivo e completamente sbagliato per i signed.