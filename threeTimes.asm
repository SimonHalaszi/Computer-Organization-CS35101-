# Simon Halaszi
# 
# This code displays the authors name (you must change
# outpAuth to display YourFirstName and YourLastName".
#
# The code then prompts the user for 3 integer values.
# The code outputs the summation of these 3 values multiplied by 3.
#
# In MARS, make certain in "Settings" to check
# "popup dialog for input syscalls 5,6,7,8,12"
#
		.data      
		.align 2   
outpAuth:   	.asciiz  "This is Simon Halaszi presenting threeTimes.\n"
		.align 2  
outpPrompt: 	.asciiz  "Please enter an integer: "
		.align 2   
outpStr:    	.asciiz  "The sum of your numbers multiplied by 3 is: "
		.align 2
outpNewL:   	.asciiz  "\n"


# main begins
            .text      # code section begins
            .globl	main 
main:  
###############################################################
# system call to display the author of this code
	la $a0, outpAuth	# system call 4 for print string needs address of string in $a0
	li $v0, 4		# system call 4 for print string needs 4 in $v0
	syscall	

# system call to prompt user for input
	la $a0, outpPrompt	# system call 4 for print string needs address of string in $a0
	li $v0, 4		# system call 4 for print string needs 4 in $v0
	syscall	
	 
###############################################################
# write a system call to read the user's integer value

# system call to read the user's integer value
	li $v0, 5 # Reading integer
	syscall
	move $t0, $v0 # Store first integer in $t0

# We have not studied looping, so you will need to repeat the prompt for input
# and do the calculation as you see fit

# prompt for second integer
    	la $a0, outpPrompt
    	li $v0, 4
    	syscall
	
	li $v0, 5
	syscall
	move $t1, $v0 # Store second integer in $t1
	
# prompt for third integer
    	la $a0, outpPrompt
    	li $v0, 4
    	syscall
    
    	li $v0, 5
    	syscall
    	move $t2, $v0  # Store third integer in $t2	

# Computing sum and then product of sum times three
	add $t3, $t0, $t1
	add $t3, $t3, $t2
	li $t4, 3
	mul $t3, $t3, $t4

# system call to display "The sum of your numbers multiplied by 3 is: "
	la $a0, outpStr 	# system call 4 for print string needs address of string in $a0
	li $v0, 4		# system call 4 for print string needs 4 in $v0
	syscall  	
################################################################
# write a system call to display the calculation

# Displaying result value
	move $a0, $t3
	li $v0, 1
	syscall
	
# Printing a newline
	la $a0, outpNewL
	li $v0, 4
	syscall

# Exit gracefully
        li   $v0, 10       # system call for exit
        syscall            # close file
###############################################################
