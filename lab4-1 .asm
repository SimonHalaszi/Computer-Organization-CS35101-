# Simon Halaszi
# 
# This program will prompt for integers until a 0 is entered
# the program will add all these integers together as it goes along
# once a 0 is entered the program prints the sum and exits

            	.data
prompt:         .asciiz "Enter an integer (0 to stop): "
resultMsg:      .asciiz "The sum is: "
newline:        .asciiz "\n"

	.text
	.globl main

main:
###############################################################
# Initialize the sum variable to 0

	# Sum variable
	addi $t0, $zero, 0

###############################################################
# Main loop for reading in and summing the integers
input_loop:

	# Print prompt
	li $v0, 4
	la $a0, prompt
	syscall

	# Read an integer from the console
	li $v0, 5
	syscall
	move $t1, $v0
	
	# Check if input is zero; if so it is exit
	beq $t1, $zero, after_loop

	# Add the input integer to the running sum
	add $t0, $t0, $t1

	# Loop back
	j input_loop

###############################################################
# After the loop, here we print the result
after_loop:

	# Print the result string
	li $v0, 4
	la $a0, resultMsg
	syscall

	# Print the sum
	li $v0, 1
	move $a0, $t0
	syscall

	# Printing a new line
	li $v0, 4
	la $a0, newline
	syscall

###############################################################
# Exit the Program

	li $v0, 10
	syscall
