main:
    # Allocate 3 matrices (100 bytes each)
    addi $a0, $zero, 100
    addi $v0, $zero, 9
    syscall
    add $s0, $zero, $v0      # A

    addi $a0, $zero, 100
    addi $v0, $zero, 9
    syscall
    add $s1, $zero, $v0      # B

    addi $a0, $zero, 100
    addi $v0, $zero, 9
    syscall
    add $s2, $zero, $v0      # C

    # Initialize A=2, B=3, C=0
    add $t0, $zero, $zero
    addi $t1, $zero, 25

init_loop:
    beq $t0, $t1, start_mult
    sll $t2, $t0, 2

    add $t3, $s0, $t2
    addi $t4, $zero, 2
    sw $t4, 0($t3)

    add $t3, $s1, $t2
    addi $t4, $zero, 3
    sw $t4, 0($t3)

    add $t3, $s2, $t2
    sw $zero, 0($t3)

    addi $t0, $t0, 1
    j init_loop

# Matrix multiplication C = A * B
start_mult:
    addi $s3, $zero, 5
    add $t0, $zero, $zero      # i = 0

loop_i:
    beq $t0, $s3, end_prog
    add $t1, $zero, $zero      # j = 0

loop_j:
    beq $t1, $s3, end_j

    mult $t0, $s3
    mflo $t3
    add $t3, $t3, $t1
    sll $t3, $t3, 2
    add $s4, $s2, $t3
    lw $s5, 0($s4)             # accumulator

    add $t2, $zero, $zero      # k = 0

loop_k:
    beq $t2, $s3, end_k

    mult $t0, $s3
    mflo $t4
    add $t4, $t4, $t2
    sll $t4, $t4, 2
    add $t5, $s0, $t4
    lw $t6, 0($t5)

    mult $t2, $s3
    mflo $t4
    add $t4, $t4, $t1
    sll $t4, $t4, 2
    add $t5, $s1, $t4
    lw $t7, 0($t5)

    mult $t6, $t7
    mflo $t8
    add $s5, $s5, $t8

    addi $t2, $t2, 1
    j loop_k

end_k:
    sw $s5, 0($s4)
    addi $t1, $t1, 1
    j loop_j

end_j:
    addi $t0, $t0, 1
    j loop_i

end_prog:
    addi $v0, $zero, 10
    syscall


# Comparison (Handwritten vs Compiler)
# 1. Loop counters kept in registers instead of stack memory.
# 2. C[i][j] accumulated in $s5 and stored once after k-loop.
# 3. Address offsets use sll (×4) instead of repeated memory ops.
# 4. Reduces memory access and redundant calculations in inner loop.