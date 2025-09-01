.data
stringa_in: .string "Inserire due caratteri da tastiera:\n"
input: .zero 3 #2 caratteri + newline

.text
main:
    la a0, stringa_in
    li a7, 4
    ecall
    
    li a7, 63 #read
    li a0, 0 #modalita lettura
    la a1, input #indirizzo dove salvare caratteri letti
    li a2, 3 #caratteri da leggere
    ecall
    
    lb t1, 0(a1) #t1 = A
    lb t2, 1(a1) #t2 = B
    
    xor t0, t1, t2 #a xor b
    not t3, t2 #not b
    and t3, t1, t3 #a and (not b)
    not t3, t3 #not(a and (not b))
    or t0, t3, t0 #not(a and (not b)) or (a xor b)
    
    #rappresento C su 8 bit
    andi a0, t0, 0x0FF	#azzeramento della parte più significativa del risultato (i 24 MSB diventano 0 e lasciano solo gli ultimi 8 bit LSB attivi)
    li a7, 35
    ecall
    
    li a7, 10
    ecall
    
#Ah perfetto, ora ha molto più senso la domanda! Se stai ottenendo sempre 0b00000000000000000000000011111111 (cioè 0xFF o 255 in decimale), allora c'è una spiegazione molto probabile legata al comportamento delle operazioni bitwise e all’estensione del segno nel contesto di RISC-V.
#?? L’istruzione NOT in RISC-V. RISC-V non ha una vera istruzione NOT, ma si implementa così:
#not t0, t1     # Si implementa come: xori t0, t1, -1
#Questo esegue un complemento a uno su 32 bit. Quindi anche se A e B sono su 8 bit, quando fai NOT, il risultato sarà su 32 bit, cioè:
#NOT(00000001) ? 11111111 11111111 11111111 11111110
#Quindi operazioni successive diventano contaminate da tutti gli 1 negli altri 24 bit!
#?? Poi, ~(A & ~B) produce tutti 1 (0xFFFFFFFF)
#~B ? 0xFFFFFFxx (dove xx è l'inverso di B sugli 8 bit, ma il resto sono 1)
#A & ~B ? 8 bit validi, ma sempre estesi a 32 bit
#Poi fai ~(...) ? di nuovo ottieni tanti 1, quindi 0xFFFFFFFF
#?? E infine: 0xFFFFFFFF | (A ^ B) ? sempre 0xFFFFFFFF
#Perché qualsiasi cosa OR 0xFFFFFFFF ti dà... 0xFFFFFFFF ??
#? Soluzione (in RISC-V):
#Devi mascherare il risultato con AND 0xFF per tenerlo su 8 bit:
#andi t0, t0, 0xFF
#Fallo alla fine dell'operazione logica su C, così ottieni il valore reale su 8 bit.
#Hai questo risultato perché le operazioni logiche sono su 32 bit, ma il tuo esercizio si aspetta solo gli 8 bit meno significativi. Quindi maschera sempre con 0xFF dopo aver calcolato C.

#0x0FF = 0b11111111 = 255
#È una maschera di 8 bit con tutti i bit a 1. Serve per:
#"tenere" solo gli 8 bit meno significativi di un numero
#"azzerare" tutto il resto
#es: Se hai un numero su 32 bit, tipo:
#0b11111111_11111111_11111111_00001111  (0xFFFFFF0F)
#n & 0xFF
#0b00000000_00000000_00000000_00001111  (cioè 0x0F)
#perchè i 24 MSB di 0x0ff sono tutti 0 e con and daranno sempre 0, mentre gli 8 LSB restituiranno il numero originale n