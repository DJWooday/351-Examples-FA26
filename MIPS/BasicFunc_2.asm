main:
li $s0 30 # a
li $s1 19 # b 
li $s2 20 # c

move $a0 $s0 # load params 
move $a1 $s1
move $a2 $s2

jal sumOfThree
move $a0 $v0
li $v0 1
syscall

j end

sumOfTwo:
add $t0 $a0 $a1
move $v0 $t0
jr $ra

sumOfThree:
add $t0 $a0 $a1
add $v0 $t0 $a2
jr $ra

end:
li $v0 10
syscall