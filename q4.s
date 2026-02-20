# allocate 10 integers
addi $a0, $zero, 40
addi $v0, $zero, 9
syscall 
add $s0, $zero, $v0

# initialize sorted array
addi $t0, $zero, 10
addi $t0, $zero, 20
addi $t0, $zero, 30
addi $t0, $zero, 40
addi $t0, $zero, 50
addi $t0, $zero, 60
addi $t0, $zero, 70
addi $t0, $zero, 80
addi $t0, $zero, 90
addi $t0, $zero, 100

# search for 70
add $a0, $zero, $s0
addi $a1, $zero, 10
addi $a2, $zero, 70
jal binary_search
add $s1, $zero, $v0

# search for 45
add $a0, $zero, $s0
addi $a1, $zero, 10
addi $a2, $zero, 45
jal binary_search
add $s2, $zero, $v0

addi $v0, $zero, 10
syscall


# Binary search
# $a0 = base, $a1 = length, $a2 = target
# returns index in $v0 or -1    

binary_search:
    add $t0, $zero, $zero
    addi $t1, $a1, -1

bs_loop:
    slt $t2, $t1, $t0
    bne $t2, $zero, not_found

    add $t3, $t0, $t1
    sra $t4, $t3, 1

    sll $t5, $t4, 2
    add $t5, $a0, $t5
    lw $t6, 0($t5)

    beq $t6, $a2, found

    slt $t7, $t6, $a2
    bne $t7, $zero, search_upper

search_lower:
    addi $t1, $t4, -1
    j bs_loop

search_upper:
    addi $t0, $t4, 1
    j bs_loop

not_found:
    addi $v0, $zero, -1
    jr $ra

found:
    add $v0, $zero, $t4
    jr $ra