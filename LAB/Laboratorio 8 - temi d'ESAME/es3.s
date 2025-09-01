.equ NUM, 5
.equ DIM, NUM*4
.equ SCONTO, 30
.equ ARROTONDA, 1

.data
prezzi: .word 39, 1880, 2394, 1000, 1590
scontati: .zero DIM #è un vettore di word formato da 5 zeri

.text
main:    la a0, prezzi
    la a1, scontati
    li a2, NUM
    li a3, SCONTO
    li a4, ARROTONDA
    jal calcola_sconto
    li a7, 10
    ecall
	

calcola_sconto:	
#a0 indirizzo del vettore prezzi, contenente i prezzi di ciascun articolo
#a1 indirizzo del vettore scontati, inizialmente inizializzato a zero
#a2 numero di elementi contenuti nei due vettori
#a3 ammontare dello sconto percentuale da applicare
#a4 eventuale arrotondamento. Se il valore del parametro è 1, si deve eseguire un arrotondamento #alla cifra superiore qualora la parte decimale del prezzo scontato sia maggiore o uguale a 0,5. #Se il valore del parametro è 0, il prezzo scontato è sempre arrotondato alla cifra inferiore.
	mv t0, a2 #t0 contiene il numero di elementi -> counter quando arriva a 0 non + elementi
	li t6, 0 #contiene sconto tot
	#se resto valore >=50 eccesso - se resto <50 difetto

ciclo:	beq t0, zero, fine #se counter = 0 -> non ho più elementi da controllare
	li t5, 50
	lw t1, 0(a0)
	#calcolo sconto
	mul t2, t1, a3
	li t3, 100

    #se va arrotondato
	remu t4, t2, t3 

	divu t2, t2, t3 #t2 sconto intero
	beq a4, zero, difetto #se non va arrotondato

	#se resto sconto >=50 eccesso - se resto <50 difetto
	blt t4, t5, difetto

	#faccio valore-sconto
     addi t2, t2, 1
	sub t1, t1, t2 #valore scontato per eccesso
	j carica
	

difetto:
	sub t1, t1, t2 #valore scontato per difetto

carica:	add t6, t6, t2 #valore sconto totale
	#carico valore scontato
	sw t1, 0(a1)
     addi t0, t0, -1
	addi a0, a0, 4
	addi a1, a1, 4 
	j ciclo
	
fine:
	mv a0, t6
	li a7, 1
	ecall
	jr ra