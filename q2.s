# allocate matrix A
addi $a0, $zero, 64
addi $v0, $zero, 9 # syscall 9 to allocate heap memory
syscall
add $s0, $zero, $v0

# allocate matrix B
addi $a0, $zero, 64
addi $v0, $zero, 9
syscall
add $s1, $zero, $v0

# allocate matrix C
addi $a0, $zero, 64
addi $v0, $zero, 9
syscall
add $s2, $zero, $v0

# fill matrix A and B with some values
add $t0, $zero, $zero
addi $t1, $zero, 16

populate_loop:
    beq $t0, $t1, start_addition
    
    sll $t2, $t0, 2
    
    add $t3, $s0, $t2
    addi $t4, $zero, 2 
    sw $t4, 0($t3)
    
    add $t5, $s1, $t2
    addi $t6, $zero, 3 
    sw $t6, 0($t5)
    
    addi $t0, $t0, 1
    j populate_loop

# matrix C = A + B
reset_counter:
    add $t0, $zero, $zero

matrix_add_loop:
    beq $t0, $t1, end_program
    
    sll $t2, $t0, 2
    
    add $t3, $s0, $t2
    lw $t4, 0($t3)     
    
    add $t5, $s1, $t2
    lw $t6, 0($t5)     
    
    add $t7, $t4, $t6
    
    add $t8, $s2, $t2
    sw $t7, 0($t8)
    
    addi $t0, $t0, 1
    j matrix_add_loop

end_program:
    addi $v0, $zero, 10 # syscall 10 to exit
    syscall