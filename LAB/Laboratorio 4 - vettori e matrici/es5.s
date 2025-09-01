.equ dim, 10

.data
pitagora: .zero 100 #tabella 10*10
space: .string " "
newline: .string "\n"

.text
main:
    la t0, pitagora
    li t1, 1 #conta righe
    li t4, dim #max dim
    
ciclo_rig:
    li t2, 1 #contatore colonne
ciclo_col:
    mul t3, t1, t2
    sb t3, 0(t0)
    
stampa:
    li a7, 1
    lb a0, 0(t0)
    ecall
    li a7, 4
    la a0, space
    ecall
    
    addi t0, t0, 1
    addi t2, t2, 1
    ble t2, t4, ciclo_col
    addi t1, t1, 1
    
    li a7, 4
    la a0, newline
    ecall
    
    ble t1, t4, ciclo_rig
    li a7, 10
    ecall