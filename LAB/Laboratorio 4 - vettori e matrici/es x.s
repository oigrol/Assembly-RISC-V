.bss
array: .word 21 #20 valori + newline

.text
main:
    la a0, array
    addi s0, zero, 0 #i
    addi t2, zero, 19 # devo salvare 20 valori
    
loop:
    bge s0, t2, fine #se s0 >=t2 -> i>=19
    slli t0, s0, 2 #t0=i*4
    add t0, t0, a0 #indirizzo di array[i]
    lw t1, 0(t0) #t1=array[i]
    slli t1, t1, 3 #t1 = array[i] * 8
    sw t1, 0(t0) #array[i] = array[i] * 8
    addi s0, s0, 1 #i = i+1
    j loop #repeat
    
fine:
    li a7, 10
    ecall
    
    #words 32 bit = 4 byte -> interi
    #halfwords 16 bit = 2 byte -> unicode -> ASCII 7bit per ogni carattere
    #byte 8 bit = 1 byte -> caratteri