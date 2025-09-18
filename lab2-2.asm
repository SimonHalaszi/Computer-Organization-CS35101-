# Simon Halaszi
# 
# The program prompts the user to enter two values and swaps them 
# using only one additional register.

		.data      
		.align 2   
outpMode: 	.asciiz  "Enter 1 for float mode, 0 for string mode: "
outpPromptA: 	.asciiz  "Please enter the first value: "
outpPromptB: 	.asciiz  "Please enter the second value: "
		.align 2   
outpResult:    	.asciiz  "After swapping: "
displayA:   	.asciiz  "First value: "
displayB:   	.asciiz  "Second value: "
		.align 2
outpNewL:   	.asciiz  "\n"
bufferA:   	.space 50
bufferB:   	.space 50

            .text
            .globl	main 
main:  
###############################################################

# Prompt user for mode selection
	la $a0, outpMode	
	li $v0, 4		
	syscall	

	li $v0, 5 	# Read user input for mode (0 or 1)
	syscall
	move $t0, $v0 	# Store mode in $t0

# Conditional branching based on mode
	beq $t0, 1, float_mode    # If 1, go to float swap
	j string_mode             # If 0, go to string swap

###############################################################

# Floating point mode: For floats and integers
float_mode:
	# Prompt and Read First Float
	la $a0, outpPromptA
	li $v0, 4
	syscall

	li $v0, 6       # Read float
	syscall
	mov.s $f1, $f0  # Store in $f0

	# Prompt and Read Second Float
	la $a0, outpPromptB
	li $v0, 4
	syscall

	li $v0, 6
	syscall
	mov.s $f2, $f0  # Store in $f1

	# Swap using one other temporary register
	mov.s $f0, $f1  # Temp = A
	mov.s $f1, $f2  # A = B
	mov.s $f2, $f0  # B = Temp

	# Print swapped values
	j print_results_float  # Jump to print float results

###############################################################

# String mode: For strings
string_mode:
	# Prompt and Read First String
	la $a0, outpPromptA
	li $v0, 4
	syscall

	li $v0, 8
	la $a0, bufferA
	li $a1, 50
	syscall

	# Prompt and Read Second String
	la $a0, outpPromptB
	li $v0, 4
	syscall

	li $v0, 8
	la $a0, bufferB
	li $a1, 50
	syscall

	# Swap string pointers using one other register
	# Loading addresses of strings into registers
	la $t0, bufferA
	la $t1, bufferB
	move $t2, $t0   # Temp = A (bufferA address)
	move $t0, $t1   # A = B
	move $t1, $t2   # B = Temp

	# Print swapped values
	j print_results_string  # Jump to print string results

###############################################################

# Printing Float mode Results
print_results_float:
	li $v0, 4
	la $a0, outpNewL
	syscall
	
	li $v0, 4
	la $a0, outpResult
	syscall
	
	li $v0, 4
	la $a0, outpNewL
	syscall

	li $v0, 4
	la $a0, displayA
	syscall

	li $v0, 2
	mov.s $f12, $f1
	syscall

	li $v0, 4
	la $a0, outpNewL
	syscall

	li $v0, 4
	la $a0, displayB
	syscall

	li $v0, 2
	mov.s $f12, $f2
	syscall

	j exit_program

###############################################################

# Prting string mode results
print_results_string:
	li $v0, 4
	la $a0, outpNewL
	syscall
	
	li $v0, 4
	la $a0, outpResult
	syscall
	
	li $v0, 4
	la $a0, outpNewL
	syscall

	li $v0, 4
	la $a0, displayA
	syscall

	li $v0, 4
	move $a0, $t0
	syscall

	li $v0, 4
	la $a0, displayB
	syscall

	li $v0, 4
	move $a0, $t1
	syscall

	j exit_program

###############################################################

# Exit program
exit_program:
	li $v0, 10
	syscall

###############################################################
