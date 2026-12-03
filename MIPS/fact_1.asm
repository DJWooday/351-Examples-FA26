.text

main:
li $s0 3 # load x = 3

addi $sp $sp -4 # make room for 1 word
sw $s0 0($sp)
move $a0 $s0 # step 1
jal fact # step 2
lw $s0 0($sp)
addi $sp $sp 4



fact:
ble $a0 1 fact_base

addi $sp $sp -8
sw $a0 0($sp)
sw $ra 4($sp)

addi $a0 $a0 -1
jal fact

move $t0 $v0
lw $t1 0($sp)
lw $ra 4($sp)
mul $v0 $t1 $t0
jr $ra

fact_base:
li $v0 1
jr $ra 