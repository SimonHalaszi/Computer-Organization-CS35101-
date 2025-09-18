# Simon Halaszi
#
# This program reads in three integers, adds them all together, then finds the
# smallest integer of the three and subtracts it.

            	.data
prompt1:        .asciiz "Enter the first integer: "
prompt2:        .asciiz "Enter the second integer: "
prompt3:        .asciiz "Enter the third integer: "
resultMsg:      .asciiz "The sum of the largest two is: "
newline:        .asciiz "\n"

	.text
	.globl main

main:
###############################################################
# Read the Three Integers

	# Print prompt
	li $v0, 4               
	la $a0, prompt1
	syscall

	# Read in integer
	li $v0, 5
	syscall
	move $t0, $v0

	# Print prompt again
	li $v0, 4
	la $a0, prompt2
	syscall

	# Read in another integer
	li $v0, 5
	syscall
	move $t1, $v0

	# Print prompt once again
	li $v0, 4                  
	la $a0, prompt3
	syscall

	# Read in last integer
	li $v0, 5   
	syscall
	move $t2, $v0    

###############################################################
# Adding all three integers together

	add $t3, $t0, $t1
	add $t3, $t3, $t2

###############################################################
# Find the Smallest Integer

	# Set first integer to the minimum integer
	move $t4, $t0

	# Compare second integer with first integer
	# If second integer is smaller jump to set_mintosec, if isnt we check third integer
	blt $t1, $t4, set_min_to_sec     
	j check_third

set_min_to_sec:
	move $t4, $t1               # update minimum to second integer

check_third:
	# Compare third integer with first integer
	# If third integer is smaller jump to set_mintothird, if it isnt jump to calc_result
	blt $t2, $t4, set_min_to_third      
	j calc_result

set_min_to_third:
	move $t4, $t2               # update minimum to third integer

###############################################################
# Compute the Sum of the Largest Two Integers, done by subtracting smallest number found in last section
calc_result:
	sub $t5, $t3, $t4

###############################################################
# Print the Result

	# Print the result string
	li $v0, 4                   
	la $a0, resultMsg
	syscall

 	# Print the sum
	li $v0, 1
	move $a0, $t5
	syscall

	# Print a new line
	li $v0, 4
	la $a0, newline
	syscall

###############################################################
# Exit the Program

	li $v0, 10
	syscall
