#OBIETTIVI
#Operazioni di moltiplicazione
#-Verifica dell?overflow con segno/senza segno
#Lettura di interi da tastiera
#?con segno/senza segno

#Istruzione	Tipo Operandi	Parte restituita	Come verificare overflow
#mul	signed ? signed	32 bit (low)	Usa anche mulh, controlla se mulh ? 0
#mulh	signed ? signed	32 bit (high)	Se ? 0, overflow
#mulhu	unsigned ? unsigned	32 bit (high)	Se ? 0, overflow
#mulhsu	signed ? unsigned	32 bit (high)	Se ? 0, overflow

#Moltiplicazione su 32 bit: mul rd, rs1, rs2
#QUESTI ALTRI SERVONO PER VERIFICA OVERFLOW
#Moltiplicazione unsigned su 64 bit parte alta: mulhu rd, rs1, rs2
#Moltiplicazione signed su 64 bit parte alta: mulh rd, rs1, rs2
#Moltiplicazione su 64 bit tra signed e unsigned parte alta: mulhsu rd, rs1, rs2
.equ '\n' 10 #'\n'=10

.data
op1: .word 0x0000D000
op2: .word 0xFFFFD000
overflow_message: .string "\nLa moltiplicazione ha subito overflow\n"

#Considerando le due variabili come unsigned,
#per ognuna delle seguenti moltiplicazioni si
#visualizzi il risultato oppure si segnali l?overflow
.text
main:
    la t0, op1
    lw t1, 0(t0)
    la t0, op2
    lw t2, 0(t0)
    
    #verifica overflow: op1 * op1
    mulhu t0, t1, t1 
    beq t0, zero, molt_1 #se 32 bit pi? alti = 0 no overflow
    #se t0!=0 overflow
    li a7, 4
    la a0, overflow_message
    ecall
    j newline1
    
    #se non overflow: fai op1 * op1
molt_1:
    mul a0, t1, t1 #esegue moltiplicazione sui 32 bit pi? bassi -> ho stabilito che risultato non ha overflow
    li a7, 36 #print int unsigned
    ecall
    
    #vai a capo
newline1:
    li a7, 11
    li a0, '\n'
    ecall
    
    #verifica overflow: op2 * op2
    mulhu t0, t2, t2
    beq t0, zero, molt_2 #se 32 bit pi? alti = 0 no overflow
    #se t0!=0 overflow
    li a7, 4
    la a0, overflow_message
    ecall
    j newline2
    
    #se non overflow: fai op2 * op2
molt_2:
    mul a0, t2, t2 #esegue moltiplicazione sui 32 bit pi? bassi -> ho stabilito che risultato non ha overflow
    li a7, 36 #print int unsigned
    ecall
    
    #vai a capo
newline2:
    li a7, 11
    li a0, '\n'
    ecall
    
# Verifica overflow: op1 * op2 (unsigned)
# Se mulhu ? 0 --> overflow, altrimenti procedi con mul
    #verifica overflow: op1 * op2
    mulhu t0, t1, t2
    beq t0, zero, molt_3 #se 32 bit pi? alti = 0 no overflow
    #se t0!=0 overflow
    li a7, 4
    la a0, overflow_message
    ecall
    j fine
    
    #se non overflow: fai op1 * op2
molt_3:
    mul a0, t1, t2 #esegue moltiplicazione sui 32 bit pi? bassi -> ho stabilito che risultato non ha overflow
    li a7, 36 #print int unsigned
    ecall
    
fine:
    li a7, 10
    ecall
    
#Se vuoi aggiungere la lettura di valori da tastiera, puoi farlo cosi:
    
# Leggi primo intero unsigned
#li a7, 35     # syscall per leggere intero unsigned
#ecall
#mv t1, a0     # salva in t1
# Leggi secondo intero unsigned
#li a7, 35
#ecall
#mv t2, a0     # salva in t2
