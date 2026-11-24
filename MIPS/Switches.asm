li $s0 100

beq $s0 1 case1
beq $s0 2 case2
beq $s0 3 case3
j default

case1:
li $s7 2
j endSwitch

case2:
li $s7 3
j endSwitch

case3:
li $s7 4
j endSwitch

default:
li $s7 -1

endSwitch:
li $v0 1
move $a0 $s7
syscall
