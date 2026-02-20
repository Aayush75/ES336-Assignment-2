add $t0, $zero, $zero # loop counter
addi $t1, $zero, 100 # array size
add $t2, $zero, $gp # I am assuming the array starts at the address in $gp
add $t3, $zero, $zero # sum variable

lw $t4, 0($t2) # load A[0]
add $v0, $zero, $t4 # highest value
add $v1, $zero, $zero # index of highest value
add $s0, $zero, $t4 # lowest value
add $s1, $zero, $zero # index of lowest value

loop:
    beq $t0, $t1, end_loop
    lw $t4, 0($t2)
    add $t3, $t3, $t4
    
    slt $t5, $v0, $t4
    beq $t5, $zero, check_low
    add $v0, $zero, $t4
    add $v1, $zero, $t0
    
check_low:
    slt $t5, $t4, $s0
    beq $t5, $zero, next_iter
    add $s0, $zero, $t4
    add $s1, $zero, $t0

next_iter:
    addi $t0, $t0, 1
    addi $t2, $t2, 4
    j loop

end_loop:
    addi $t6, $zero, 100
    div $t3, $t6
    mflo $s2