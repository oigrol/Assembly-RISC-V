.text
main:
    li t0, 3 #00000011
    li t1, 1 #00000001
    
    xor t0,t0,t1 #00000010
    xor t1, t1,t0 #00000011 t1=t0
    xor t0,t0,t1 #00000001 t0=t1
    
    li a7,10 
    ecall