.equ '\n', 10
.equ '0', 48
.equ '9', 57

.data
input: .string "Inserisci numero:\n"
errore: .string "Numero non valido\n"

.bss
carattere: .zero 1

.text
main:
    jal leggiIntero #in a0 mi ritorna n
    mv s0, a0
    
    jal leggiIntero #in a0 mi ritorna k
    mv a1, a0
    mv a0, s0
    blt a0, a1, error
    
    jal combina
    #a0 = n
    #a1 = k
    #risultato ritornato in a0
    li a7, 1
    ecall
    j fine
  
# Combina(n, k): ritorna C(n,k) = n*(n-1)*...*(n-k+1)/k! 
combina:
    mv t0, a0 #n
    mv t1, a1 #k
    sub t2, t0, t1 #n-k
    addi t2, t2, 1 #t2 = n-k+1
    li t3, 1 #target denominatore
    
ciclo_num:
    addi a0, a0, -1
    mul t0, t0, a0
    bgt a0, t2, ciclo_num
ciclo_den:
    beq a1, t3, skip #se k e 1 mi fermo
    addi a1, a1, -1
    mul t1, t1, a1
skip:
    div t0, t0, t1
    mv a0, t0
    jr ra    
        
leggiIntero:
    la a0, input
    li a7, 4
    ecall
    
    li a7, 63
    li a0, 0
    la a1, carattere
    li a2, 1
    ecall
    
    lb a0, 0(a1)
    
    li   t1, '\n'
    beq  a0, t1, leggiIntero  # se è newline, rileggo (scarto)
    
    li t0, '0'
    blt a0, t0, error
    li t0, '9'
    bgt a0, t0, error
    addi a0, a0, -'0'
    jr ra
    
error:
    li a7, 4
    la a0, errore
    ecall
    
fine:
    li a7, 10
    ecall