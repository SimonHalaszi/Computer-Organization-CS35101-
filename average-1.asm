# Simon Halaszi
# 
# The program prompts the user for an integer, n, which will be the number of float inputs
# The program then loops and ask for n number of floats and sums them
# The program then finds the average of these floats and prints the result

    	   	.data
zero:       	.float 0.0
promptCount:	.asciiz "How many numbers would you like to average? "
promptValue:	.asciiz "Please enter a 3 digit decimal d.dd: "
resultMsg:  	.asciiz "The average is: "
newline:    	.asciiz "\n"

    	.text
    	.globl main

main:
###############################################################

# Prompt for number of values (N)
    
    	# Printing prompt for integer
    	li $v0, 4
    	la $a0, promptCount
    	syscall

	# Getting inputted n
    	li $v0, 5
    	syscall
    	move $t0, $v0

	# Float point register that will hold the sum, starts at zero
    	l.s $f2, zero

	# Loop variable, starts at zero
    	move $t1, $zero

###############################################################

# Loop Where n Number of Floats are Read in and Summed
reading_loop:
	# if i == N, exit loop    	
    	beq $t1, $t0, exit_loop

	# Print prompt for next float
    	li $v0, 4            	
    	la $a0, promptValue
    	syscall

	# Read float from console
    	li $v0, 6
    	syscall

	# Add the inputted float to our running sum
    	add.s $f2, $f2, $f0

	# Incrementing i and looping again
    	addi $t1, $t1, 1
    	j reading_loop

###############################################################

# Code After Loop Where Average is Found and Printed
exit_loop:

	# MUST Convert integer n to float for division
    	mtc1 $t0, $f4         	# move integer n to $f4
    	cvt.s.w $f4, $f4    	# convert int in $f4 to float
    	
    	# Getting average ( Sum ($f2) / n ($f4) )
    	div.s $f6, $f2, $f4

	# Printing the result message
    	li $v0, 4
    	la $a0, resultMsg
    	syscall

	# Print the average
    	li $v0, 2
    	mov.s $f12, $f6
    	syscall

	# Print a newline
    	li   $v0, 4
    	la   $a0, newline
    	syscall

###############################################################

# Exit the program
    	li   $v0, 10
    	syscall
    	
###############################################################    	
