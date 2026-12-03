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
addi $sp $sp -12
sw $ra 4($sp)
sw $a0 0($sp)
#sw $ra -4($fp)
#sw $a0 -8($fp)

beq $a0 $zero fib_0 # if it's 0, branch to return 0
beq $a0 1 fib_1

addi $a0 $a0 -1 # call fib(n-1)
jal fib

lw $a0 0($sp) # get n back
sw $v0 8($sp) # save result of fib(n-1)

addi $a0 $a0 -2
jal fib

lw $t0 8($sp)
add $v0 $v0 $t0

j fibReturn
fib_0:
li $v0 0
j fibReturn

fib_1:
li $v0 1
j fibReturn

fibReturn:

lw $ra 4($sp)
addi $sp $sp 12
#move $sp $fp
jr $ra