.data
num: .half 1979 #16 bit = 4 byte

.text
main:
    la t0, num
    li t3, 0 #bit contati
    li t4, 16 #bit da confrontare totali
    li t5, 0 #conta il numero di 1
    lhu t1, 0(t0) #parto da MSB (a sx)
    
ciclo: 
    andi t2, t1, 1 #t2 è 1 solo se anche t1 ha 1
    beq t2, zero, next
    addi t5, t5, 1
next:
    addi t3, t3, 1
    srli t1, t1, 1 #mi sposto di un bit a dx
    blt t3, t4, ciclo

add a0, zero, t5
li a7, 1
ecall
li a7, 10
ecall