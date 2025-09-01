.bss
vett: .word 20 #oppure .zero 20*4

.text
main:
    la t0, vett
    #calcolo i primi due valori 
    li t1, 1
    sw t1, 0(t0)
    addi t0, t0, 4
    li t2, 1
    sw t2, 0(t0)
    addi t0, t0, 4
    #ora devo calcolare gli altri valori a partire da questi due
    li t4, 2 #num elementi inseriti #counter i
    li t5, 20 #num elementi tot

ciclo:
    add t3,t1, t2
    sw t3, 0(t0)
    addi t0, t0, 4 
    addi t4, t4, 1 #i=i+1
    mv t2, t1 #t2 = t1
    mv t1, t3 #t1 = t3
    blt t4, t5, ciclo
    
    li t1, 1
    li t2, 20
    la t0, vett
stampa:
    li a7,1
    lw a0, 0(t0)
    ecall
    addi t0, t0, 4
    addi t1, t1, 1
    blt t1, t2, stampa
    
    
li a7, 10
ecall