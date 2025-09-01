#Siano inizializzate in memoria le seguenti variabili di tipo byte
.data
op1: .byte 150
op2: .byte 100

#Si stampi a video la somma delle due variabili, utilizzando la ecall 1, 
#e si verifichi che il risultato sia corretto
.text
main:
    la t0, op1
    lbu t1, 0(t0) #carico in t1 il contenuto di t0, che punta a op1
    #op1 vale 150, che è maggiore di 127, quindi se la carichi con lb (load byte con segno), il valore sarà interpretato come negativo (-106).
    
    la t0, op2
    lb t2, 0(t0) #carico in t2 il contenuto di t0, che punta a op2
    # equivalente a lbu t2, 0(t0), perchè < 127
    
    add a0, t1, t2 #op1+op2
    li a7,1
    ecall
    
    #sol più scorretta
    #add t1, t1, t2
    #sb t1, 0(t0)
    #li a7, 1
    #lbu a0, 0(t0)
    #ecall
    
    li a7, 10
    ecall
    