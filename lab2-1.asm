# Simon Halaszi
#
# This code displays the author's name and then prompts
# the user for four values: w, x, y, and z.
# The program follows the algorithm:
# If (x - y) >= w, set x = y
# Else, set x = z
# Finally, it prints the new value of x.

		.data      
		.align 2  
outpPromptW: 	.asciiz  "Please enter a value for w: "
outpPromptX: 	.asciiz  "Please enter a value for x: "
outpPromptY: 	.asciiz  "Please enter a value for y: "
outpPromptZ: 	.asciiz  "Please enter a value for z: "
		.align 2   
outpResult:    	.asciiz  "The updated value of x is: "
		.align 2
outpNewL:   	.asciiz  "\n"

            .text      
            .globl	main 
main:  
###############################################################
# Prompt user and read w
	la $a0, outpPromptW	
	li $v0, 4		
	syscall	

	li $v0, 6
	syscall
	mov.s $f1, $f0

###############################################################
# Prompt user and read x
	la $a0, outpPromptX	
	li $v0, 4		
	syscall	

	li $v0, 6 		
	syscall
	mov.s $f2, $f0

###############################################################
# Prompt user and read y
	la $a0, outpPromptY	
	li $v0, 4		
	syscall	

	li $v0, 6 		
	syscall
	mov.s $f3, $f0

###############################################################
# Prompt user and read z
	la $a0, outpPromptZ	
	li $v0, 4		
	syscall	

	li $v0, 6 		
	syscall
	mov.s $f4, $f0

###############################################################
# Compute (x - y)
	sub.s $f5, $f2, $f3  # f5 = x - y

# Check if (x - y) < w
	c.lt.s $f5, $f1      # if (x - y) < w
	bc1t set_x_to_z      # Branch if true

set_x_to_y:
	mov.s $f2, $f3  # x = y
	j print_x

set_x_to_z:
	mov.s $f2, $f4  # x = z

###############################################################
# Displaying result
print_x:
	la $a0, outpResult 	
	li $v0, 4		
	syscall  	

	# Displaying updated x
	mov.s $f12, $f2
	li $v0, 2
	syscall
	
	la $a0, outpNewL
	li $v0, 4
	syscall

# Exit gracefully
        li   $v0, 10       
        syscall  
        
###############################################################
