.equ 'A' 65
.equ 'a' 97

.data
stringa: .string "parola"

.text
main:
    la s0, stringa
ciclo:
    lbu a0, 0(s0)
    beq a0, zero, fine # se il char è \0 termina
    jal converti #in a0 ritorna l'intero convertito da carattere
    sb a0, 0(s0)
    addi s0, s0, 1
    j ciclo
fine:
    li a7, 10
    ecall
    
converti:
    addi a0, a0, 'A'
    addi a0, a0, -'a'
    jr ra