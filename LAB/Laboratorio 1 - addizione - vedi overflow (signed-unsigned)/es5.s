#if (a > b)
#    swap(a, b);
#if (a > c)
#    swap(a, c);
#if (b > c)
#    swap(b, c);

.equ '\n' 10
#è una direttiva di assemblaggio (di tipo pseudo-op), e significa:
#.equ = "equate"
#Serve per definire un alias costante:
#.equ nome_costante, valore
#sta dicendo al compilatore/assembler:
#ogni volta che trovi '\n', sostituiscilo con 10
#infatti in ASCII
#\n = ASCII 10
#\t (tabulazione) = ASCII 9
#'A' = ASCII 65
#...e così via
#DOPO .equ '\n', 10
#PUOI SCRIVERE li a0, '\n'
#CHE EQUIVALE A: li a0, 10

#poi puoi usare 
#li a7, 11     # syscall: print character
#li a0, '\n'   # stampa newline
#ecall

.data
a: .word 5
b: .word 4
c: .word 9

.text
main:
    la t0, a
    lw t1, 0(t0)
    la t0, b
    lw t2, 0(t0)
    la t0, c
    lw t3, 0(t0)
    
    blt t1, t2, secondoIf #a<b? salto al secondo if
    #else -> b<a ->scambio a e b
    mv t4, t1 #t4 = a
    mv t1, t2 #a = b
    mv t2, t4 #b = t4=a
        
secondoIf:
    blt t1, t3, terzoIf #a<c? salto al terzo if
    #else -> c<a ->scambio a e c
    mv t4, t1 #t4 = a
    mv t1, t3 #a = c
    mv t3, t4 #c = t4=a
    
terzoIf:
    blt t1, t3, stampa #b<c? vado alla stampa
    #else -> c<b ->scambio b e c
    mv t4, t2 #t4 = b
    mv t2, t3 #b = c
    mv t3, t4 #c = t4=b
    
stampa: 
    li a7, 1
    mv a0, t1
    ecall

    li a7, 11
    li a0, '\n' #grazie a cio che ho scritto prima non devo scrivere 10 ma \n
    ecall
    
    li a7,1
    mv a0, t2
    ecall
    
    li a7, 11
    li a0, '\n'
    ecall
    
    li a7, 1
    mv a0, t3
    ecall
    
fine:
    li a7, 10
    ecall