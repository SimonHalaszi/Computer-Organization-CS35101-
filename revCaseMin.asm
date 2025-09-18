# Simon Halaszi
#
# This program will prompt for a string of letters
# it will then reverse the case of the entered string
# then it will find the minimum character (smallest value character) of the reversal
# it will print the reversal and the minimum character

            .data
	    .align 2
outpAuth:   .asciiz  "This is Simon Halaszi presenting revCaseMin.\n"
outpPrompt: .asciiz  "Please enter 30 characters (upper/lower case mixed):\n"
	    .align 2
outpStr:    .asciiz  "You entered the string: "
            .align 2
varStr:     .space 32
            .align 2
outpStrRev: .asciiz   "Your string in reverse case is: "
            .align 2
varStrRev:  .space 32
	    .align 2
outpStrMin: .asciiz    "The min ASCII character after reversal is: "
#
            .text
            .globl	main 

main:
# system call to display the author of this code
	la $a0,outpAuth
	li $v0,4
	syscall	

# system call to prompt user for input
	la $a0, outpPrompt
	li $v0, 4
	syscall	
	
# system call to store user input into string the string
	li $v0, 8
	la $a0, varStr
	li $a1, 32
	syscall
	
# system call to display "You entered the string: "
	la $a0, outpStr
	li $v0, 4
	syscall  	

# system call to display user input that is saved in "varStr" buffer
	la $a0, varStr
	li $v0, 4
	syscall

# determine length before newline
	la   $t1, varStr
	li   $t0, 0

len_loop:
	lb   $t2, 0($t1) 		# Load the byte
	beq  $t2, 10, len_done 		# If found newLine character branch to len_done
	beq  $t2, $zero, len_done 	# If found null character branch to len_done
	addi $t0, $t0, 1		# Otherwide increment length and advance the pointer
	addi $t1, $t1, 1
	blt  $t0, 30, len_loop 		# Continue with loop if less than 30
					# $t0 now hold character count

# Call revCase with arguements of varStr pointer and len stored in $t0
len_done:
	la   $a0, varStr
	move $a1, $t0
	jal  revCase

# Exit gracefully
	li   $v0, 10
	syscall

#
# revCase
#
revCase:
# Allocating 4 bytes for the return address of revCase which calls findMin
	addi $sp, $sp, -4
	sw   $ra, 0($sp)

# Move arguements into temp registers
	move $t0, $a0
	la   $t1, varStrRev
	move $t2, $a1
# Loading 0 into $t3 for looping
	li   $t3, 0

rev_loop:
	beq  $t3, $t2, rev_done 	# When looping variable equals foundLen stop loop
	lb   $t4, 0($t0)		# Load the byte
	li   $t5, 'A'			# Load capital A and Z for comparison
	li   $t6, 'Z'
	blt  $t4, $t5, chk_low		# If letter isnt between capital A and Z then we go to lower
	bgt  $t4, $t6, chk_low
	addi $t4, $t4, 32		# If letter is in this range we add 32 which will make it lowercase
	j    store			# Jump to store the character in reversed string
	
chk_low:
	li   $t5, 'a'			# Load lowercase A and Z for comparison
	li   $t6, 'z'
	blt  $t4, $t5, store		# If letter isnt between lowercase a and z then we go to store
	bgt  $t4, $t6, store
	addi $t4, $t4, -32		# If letter is in this range we subtract 32 which will make it capital
	
store:
	sb   $t4, 0($t1)		# Store $t4 in the byte
	addi $t0, $t0, 1		# Increment the pointers and looping varaible
	addi $t1, $t1, 1
	addi $t3, $t3, 1
	j    rev_loop			# Go back into loop

rev_done:
	li   $t4, 10			# Adding a newLine character and null character to reversed string
	sb   $t4, 0($t1)
	addi $t1, $t1, 1
	sb   $zero, 0($t1)

# Printing "Your string in reverse case is: "
	la $a0, outpStrRev
	li $v0, 4
	syscall  	

# Print reversed string
	la $a0, varStrRev
	li $v0, 4
	syscall

# Call findMin with arguements of varStrRev pointer and len stored in $t2
	la   $a0, varStrRev
	move $a1, $t2
	jal  findMin

# Restore $ra and return to main
	lw   $ra, 0($sp)
	addi $sp, $sp, 4
	jr   $ra

#
#  findMin
#
findMin:
# Move arguements into temp registers
	move $t0, $a0
	move $t1, $a1
	li   $t2, 0x7A			# Biggest possible char so this will be a bound and start for finding min
	
min_loop:
	blez $t1, min_done		# If looping variable is less than or equal to 0 we are done
	lb   $t3, 0($t0)		# Load the byte
	blt  $t3, 0x41, min_skip	# If character is less than a character that can be enetered skip it
	blt  $t3, $t2, min_upd		# If character is less than current min ( Which starts at max possible ) we update our min
# If new min wasnt found then it just goes to min_skip itself. Which is fine cause it needs to
	
# Increment the pointer, decrement the looping variable and loop back
min_skip:				
	addi $t0, $t0, 1
	addi $t1, $t1, -1
	j    min_loop
	
# Update the min character and go to min_skip
min_upd:
	move $t2, $t3
	j    min_skip
    
min_done:
# Printing "The min ASCII character after reversal is: "
	la $a0, outpStrMin
	li $v0, 4
	syscall  

# Printing the min
	move $a0, $t2
	li   $v0, 11
	syscall
   
# Printing newLine
	li   $a0, 10
	li   $v0, 11
	syscall
    
# Jumping back to revCase
	jr   $ra
