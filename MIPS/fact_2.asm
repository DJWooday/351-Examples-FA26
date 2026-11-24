.text

main:
li $s0 3 # x = 3
addi $sp $sp -4
sw $s0 0($sp)
move $a0 $s0
jal fact
lw $s0 0($sp)
addi $sp $sp 4



fact:
ble $a0 1 fact_base

addi $sp $sp -8
sw $a0 0($sp)
sw $ra 4($sp)
addi $a0 $a0 -1
jal fact

lw $a0 0($sp)
mul $t0 $v0 $a0
lw $ra 4($sp)
addi $sp $sp 8
j return

fact_base:
li $v0 1

return:
jr $ra