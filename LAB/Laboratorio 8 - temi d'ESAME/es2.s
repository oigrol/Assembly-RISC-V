.equ LUNG, 6

.data
anni: .word 1945, 2008, 1800, 2006, 1748, 1600
ris: .zero LUNG #vettore di byte della stessa lunghezza di anni, inizializzato a zero
#alla fine dovrà contenere 1 in corrispondente di un indice che contiene un anno bisestile 
#altrimenti 0

.text
main:	la a0, anni #vettore anni
	la a1, ris #vettore risultati di 0 e 1
	li a2, LUNG #lunghezza vettori
	jal bisestile
#
    mv t0, a0        # t0 = indirizzo base del vettore
    li t1, LUNG          # t1 = numero di elementi
    li t2, 0              # indice i = 0
loop:
    beq t2, t1, fine_ok      # se i == n, fine ciclo

    add t4, t0, t2        # t4 = indirizzo di vettore[i]
    lb a0, 0(t4)          # carica vettore[i] in a0

    li a7, 1              # syscall per print int
    ecall

    li a0, 10             # newline
    li a7, 11             # syscall per print char
    ecall

    addi t2, t2, 1        # i++
    j loop
#
fine_ok:
    li a7, 10             # syscall per exit
    ecall	
	
	
bisestile: li t0, 4
	li t1, 100
	li t2, 400
	li t3, 0 #counter elementi vettore controllati

ciclo:	beq t3, a2, fine #elementi finiti
	li t6, 1 #bisestile
	lw t4, 0(a0)

	remu t5, t4, t1 
	bne t5, zero, non_divisibile_cento
	remu t5, t4, t2 
	#se divisibile per 100 deve essere divisibile anche per 400 per essere bisestile
	bne t5, zero, non_bisestile 
	#se non divisibile per 400 -> non bisestile
	
non_divisibile_cento: 
	remu t5, t4, t0 #se divisibile per 4 bisestile
	bne t5, zero, non_bisestile
	#se non divisibile per 4 -> non bisestile
	j next

non_bisestile: 
	li t6, 0

next: 	sb t6, 0(a1)
	addi a0, a0, 4
    addi a1, a1, 1
	addi t3, t3, 1
	j ciclo
	
fine: jr ra
	
#Esempio:
#anni:1945, 2008, 1800, 2006, 1748, 1600
#risultato: 0, 1, 0, 0, 1, 1
#lunghezza: 6