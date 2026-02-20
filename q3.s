# Allocate stack space
addi $a0, $zero, 1024
addi $v0, $zero, 9
syscall 
add $sp, $v0, 1024

# Allocate array (5 integers)
addi $a0, $zero, 20
addi $v0, $zero, 9
syscall
add $s0, $zero, $v0

# Initialize array: [42, 15, 8, 99, 23]
addi $t0, $zero, 42; sw $t0, 0($s0)
addi $t0, $zero, 15; sw $t0, 4($s0)
addi $t0, $zero, 8;  sw $t0, 8($s0)
addi $t0, $zero, 99; sw $t0, 12($s0)
addi $t0, $zero, 23; sw $t0, 16($s0)

# quicksort(Array, 0, 4)
add $a0, $zero, $s0
add $a1, $zero, $zero
addi $a2, $zero, 4
jal quicksort

addi $v0, $zero, 10
syscall


# quicksort(v, left, right)
quicksort:
    addi $sp, $sp, -24
    sw $ra, 20($sp)
    sw $a0, 16($sp)
    sw $a1, 12($sp)
    sw $a2, 8($sp)
    sw $s0, 4($sp)
    sw $s1, 0($sp)

    slt $t0, $a1, $a2
    beq $t0, $zero, qs_exit

    # Pivot: swap(left, mid)
    add $t1, $a1, $a2
    sra $a2, $t1, 1
    jal swap

    lw $a0, 16($sp)
    lw $a1, 12($sp)
    lw $a2, 8($sp)

    add $s0, $zero, $a1
    addi $s1, $a1, 1

qs_for_loop:
    slt $t1, $a2, $s1
    bne $t1, $zero, qs_for_end

    sll $t1, $s1, 2
    add $t1, $a0, $t1
    lw $t2, 0($t1)

    sll $t3, $a1, 2
    add $t3, $a0, $t3
    lw $t4, 0($t3)

    slt $t5, $t2, $t4
    beq $t5, $zero, qs_if_end

    addi $s0, $s0, 1
    add $a1, $zero, $s0
    add $a2, $zero, $s1
    jal swap

    lw $a0, 16($sp)
    lw $a1, 12($sp)
    lw $a2, 8($sp)

qs_if_end:
    addi $s1, $s1, 1
    j qs_for_loop

qs_for_end:
    add $a2, $zero, $s0
    jal swap

    lw $a0, 16($sp)
    lw $a1, 12($sp)
    lw $a2, 8($sp)

    addi $a2, $s0, -1
    jal quicksort

    lw $a0, 16($sp)
    lw $a1, 12($sp)
    lw $a2, 8($sp)

    addi $a1, $s0, 1
    jal quicksort

qs_exit:
    lw $s1, 0($sp)
    lw $s0, 4($sp)
    lw $a2, 8($sp)
    lw $a1, 12($sp)
    lw $a0, 16($sp)
    lw $ra, 20($sp)
    addi $sp, $sp, 24
    jr $ra


# swap(v, k, j)
swap:
    sll $t1, $a1, 2
    add $t1, $a0, $t1

    sll $t2, $a2, 2
    add $t2, $a0, $t2

    lw $t3, 0($t1)
    lw $t4, 0($t2)

    sw $t4, 0($t1)
    sw $t3, 0($t2)

    jr $ra