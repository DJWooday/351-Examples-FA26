.data
fibPrompt: .asciiz "Gimme number: "

.text

main:
li $v0 4
la $a0 fibPrompt
syscall

li $v0 5
syscall
move $s0 $v0 # x is s0

move $a0 $s0
jal fib

move $s1 $v0 # result is s1

move $a0 $s1
li $v0 1
syscall

li $v0 10
syscall

fib:
move $fp $sp
addi $sp $sp -8
sw $ra 4($sp)
sw $a0 0($sp)
#sw $ra -4($fp)
#sw $a0 -8($fp)

beq $a0 $zero fib_0 # if it's 0, branch to return 0
beq $a0 1 fib_1



j fibReturn
fib_0:
li $v0 0
j fibReturn

fib_1:
li $v0 1
j fibReturn

fibReturn:

lw $ra 4($sp)
lw $a0 0($sp)
addi $sp $sp 8
#move $sp $fp
jr $ra