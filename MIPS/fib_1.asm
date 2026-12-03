.data
fibPrompt: .asciiz "Gimme numbuh: "

.text
li $v0 4
la $a0 fibPrompt
syscall

li $v0 5
syscall
move $s0 $v0 # get x into s0

move $a0 $s0 # step 1: place into argument reg
jal fib

move $s1 $v0 # get result into reg
move $a0 $s1 # cout << result
li $v0 1
syscall

li $v0 10 # exit
syscall

fib:
move $fp $sp # set frame start
addi $sp $sp -12 # moving stack pointer down
sw $ra 0($sp) # manage stack
sw $a0 4($sp)

bnez $a0 checkFib1 # if we aren't, 0 skip this part
li $v0 0
j fibReturn

checkFib1: # go here if we aren't 0
bne $a0 1 checkFibNonBase # if we aren't 1, skip this part
li $v0 1
j fibReturn

checkFibNonBase: # if we weren't base case, go here

#fib (n - 1)
addi $a0 $a0 -1
jal fib

# place result of fib(n-1) on stack
#addi $sp $sp -4 -- We commented this out to instead push the stack by 12
sw $v0 8($sp)

# a0 is messed up, gotta get it back
lw $a0 4($sp)

# now do fib n-2
addi $a0 $a0 -2 # set n-2
jal fib #do the actual call

lw $t0 8($sp)
add $v0 $v0 $t0
j fibReturn

fibReturn:
lw $ra 0($sp)
addi $sp $sp 12
jr $ra