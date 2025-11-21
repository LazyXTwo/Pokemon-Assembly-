.globl main
.data
	# Pokemon Types:
	# 0: None
	# 1: Grass
	# 2: Fire
	# 3: Water
	# 4: Bug
	# 5: Normal
	# 6: Poison
	# 7: Electric 
	# 8: Ground
	# 9: fighting
	# 10: psychic
	# 11: rock
	# 12: ghost
	# 13: flying
	# 14: ice 
	TYPE1_Data: .byte 1, 1, 1, 2, 2, 2, 3, 3, 3, 4,
		  	4, 4, 4, 4, 4, 5, 5, 5, 5, 5,
		  	5, 5, 6, 6, 7, 7, 8, 8, 6, 6,
		  	6, 6, 6, 6, 5, 5, 2, 2, 5, 5,
		  	6, 6, 1, 1, 1, 4, 4, 4, 4, 8,
		  	8, 5, 5, 3, 3, 9, 9, 2, 2, 3,
		  	3, 3, 10, 10, 10, 9, 9, 9, 1, 1,
		  	1, 3, 3, 11, 11, 11, 2, 2, 3, 3,
		  	7, 7, 5, 5, 5, 3, 3, 6, 6, 3,
		  	3, 12, 12, 12, 11, 10, 10, 3, 3, 7
	
	TYPE2_Data: .byte 6, 6, 6, 0, 0, 13, 0, 0, 0, 0,
			0, 13, 6, 6, 6, 13, 13, 13, 0, 0,
			13, 13, 0, 0, 0, 0, 0, 0, 0, 0,
			8, 0, 0, 8, 0, 0, 0, 0, 0, 0, 
			13, 13, 6, 6, 6, 1, 1, 6, 6, 0,
			0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 
			0, 9, 0, 0, 0, 0, 0, 0, 6, 6,
			6, 6, 6, 8, 8, 8, 0, 0, 10, 10,
			0, 0, 13, 13, 13, 0, 14, 0, 0, 0,
			14, 6, 6, 6, 8, 0, 0, 0, 0, 0	
			
	Effectiveness_Score: .float  0.5, 0.5, 2.0, 0.5, 1.0, 0.5, 1.0, 2.0 ,1.0, 1.0, 2.0, 1.0, 0.5, 1.0,
				2.0, 0.5, 0.5, 2.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 0.5, 1.0, 1.0, 2.0,
				0.5, 2.0, 0.5, 1.0, 1.0, 1.0, 1.0, 2.0, 1.0, 1.0, 2.0, 1.0, 1.0, 1.0,
				2.0, 0.5, 1.0, 1.0, 1.0, 0.5, 1.0, 1.0, 0.5, 2.0, 1.0, 0.5, 0.5, 1.0,
				1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 0.5, 0.0, 1.0, 1.0,
				2.0, 1.0, 1.0, 1.0, 1.0, 0.5, 1.0, 0.5, 1.0, 1.0, 0.5, 0.5, 1.0, 1.0,
				0.5, 1.0, 2.0, 1.0, 1.0, 1.0, 0.5, 0.0, 1.0, 1.0, 1.0, 1.0, 2.0, 1.0,
				0.5, 2.0, 1.0, 0.5, 1.0, 2.0, 2.0, 1.0, 1.0, 1.0, 2.0, 1.0, 0.0, 1.0,
				1.0, 1.0, 1.0, 0.5, 2.0, 0.5, 1.0, 1.0, 1.0, 0.5, 2.0, 0.0, 0.5, 2.0,
				1.0, 1.0, 1.0, 1.0, 1.0, 2.0, 1.0, 1.0, 2.0, 0.5, 1.0, 1.0, 1.0, 1.0,
				1.0, 2.0, 1.0, 2.0, 1.0, 1.0, 1.0, 0.5, 0.5, 1.0, 1.0, 1.0, 2.0, 2.0,
				1.0, 1.0, 1.0, 1.0, 0.0, 1.0, 1.0, 1.0, 1.0, 2.0, 1.0, 2.0, 1.0, 1.0,
				2.0, 1.0, 1.0, 2.0, 1.0, 1.0, 0.5, 1.0, 2.0, 1.0, 0.5, 1.0, 1.0, 1.0,
				2.0, 0.5, 0.5, 1.0, 1.0, 1.0, 1.0, 2.0, 1.0, 1.0, 1.0, 1.0, 2.0, 0.5

		  
	POKEMON1_ID: .byte 0
	POKEMON2_ID: .byte 0
	
	POKEMON1_TYPE1: .byte 0
	POKEMON1_TYPE2: .byte 0
	POKEMON2_TYPE1: .byte 0
	POKEMON2_TYPE2: .byte 0
	
	POKEMON1_TYPE1_Score: .float 0.0
	POKEMON1_TYPE2_Score: .float 0.0
	POKEMON2_TYPE1_Score: .float 0.0
	POKEMON2_TYPE2_Score: .float 0.0
	
	POKEMON1_Final_Score: .float 0.0
	POKEMON2_Final_Score: .float 0.0
.text
main:	
	# Get Pokemon ID of Pokemon 1 and 2
	li a7, 5
	ecall
	
	la a1, POKEMON1_ID
	sb a0, (a1)
	
	li a7, 5
	ecall
	
	la a1, POKEMON2_ID
	sb a0, (a1)
	
	# Determine Pokemon type based on Pokemon ID
	la x10, TYPE1_Data
	la x11, TYPE2_Data
	la x12, POKEMON1_ID
	la x13, POKEMON1_TYPE1
	la x14, POKEMON1_TYPE2
	
	lb x15, (x12)
	addi x15, x15, -1
	add x10, x10, x15
	add x11, x11, x15
	
	lb x15, (x10)
	sb x15, (x13)
	
	lb x15, (x11)
	sb x15, (x14)
	
	la x10, TYPE1_Data
	la x11, TYPE2_Data
	la x12, POKEMON2_ID
	la x13, POKEMON2_TYPE1
	la x14, POKEMON2_TYPE2
	
	lb x15, (x12)
	addi x15, x15, -1
	add x10, x10, x15
	add x11, x11, x15
	
	lb x15, (x10)
	sb x15, (x13)
	
	lb x15, (x11)
	sb x15, (x14)
	
	# Clear registers
	li x10, 0x0
	li x11, 0x0
	li x12, 0x0
	li x13, 0x0
	li x14, 0x0
	li x15, 0x0
	
	# Compute pokemon effectiveness score for pokemon1 type1
	la x10, POKEMON1_TYPE1 
	la x11, POKEMON2_TYPE1
	la x12, POKEMON2_TYPE2
	jal ra, Compute_PokemonType_Score
	la x10, POKEMON1_TYPE1_Score
	fsw f10, (x10)
	
	# Compute pokemon effectiveness score for pokemon1 type2	
	la x10, POKEMON1_TYPE2 
	lb x9, (x10)
	beqz x9, Skip_POKEMON1_TYPE2
	la x11, POKEMON2_TYPE1
	la x12, POKEMON2_TYPE2
	jal ra, Compute_PokemonType_Score
	la x10, POKEMON1_TYPE2_Score
	fsw f10, (x10)
	
	la x10, POKEMON1_TYPE1_Score
	la x11, POKEMON1_TYPE2_Score
	li x12, 2
	
	flw f10, (x10)
	flw f11, (x11)
	fadd.s f10, f10, f11
	fcvt.s.w f12, x12
	fdiv.s f10, f10, f12	 
	
	Skip_POKEMON1_TYPE2:
		la x10, POKEMON1_Final_Score
		fsw f10, (x10)
		
	# Compute pokemon effectiveness score for pokemon2 type1
	la x10, POKEMON2_TYPE1 
	la x11, POKEMON1_TYPE1
	la x12, POKEMON1_TYPE2
	jal ra, Compute_PokemonType_Score
	la x10, POKEMON2_TYPE1_Score
	fsw f10, (x10)
	
	# Compute pokemon effectiveness score for pokemon2 type2	
	la x10, POKEMON2_TYPE2 
	lb x9, (x10)
	beqz x9, Skip_POKEMON2_TYPE2
	la x11, POKEMON1_TYPE1
	la x12, POKEMON1_TYPE2
	jal ra, Compute_PokemonType_Score
	la x10, POKEMON2_TYPE2_Score
	fsw f10, (x10)
	
	la x10, POKEMON2_TYPE1_Score
	la x11, POKEMON2_TYPE2_Score
	li x12, 2
	
	flw f10, (x10)
	flw f11, (x11)
	fadd.s f10, f10, f11
	fcvt.s.w f12, x12
	fdiv.s f10, f10, f12	
		
	Skip_POKEMON2_TYPE2:
		la x10, POKEMON2_Final_Score
		fsw f10, (x10) 
	
	# Final Comparison of Scores to check winner
	la x10, POKEMON1_Final_Score
	la x11, POKEMON2_Final_Score
	flw f10, (x10)
	flw f11, (x11)
	
	feq.s x10, f10, f11
	bgt x10, x0, Tie
	
	flt.s x11, f10, f11
	beqz x11, Player1_Wins
	
	# Player 2 Wins
	li a7, 11
	li a0, 0xA
	ecall
		
	li a7, 1
	la a1, POKEMON2_ID
	lb a0, (a1)
	ecall	
	
	j Fin
	
	Player1_Wins:
		li a7, 11
		li a0, 0xA
		ecall	
		
		li a7, 1
		la a1, POKEMON1_ID
		lb a0, (a1)
		ecall
		
		j Fin
	
	Tie:
		li a7, 1
		li a0, -1
		ecall	
	
	Fin:
		nop
	##########################	FOR TESTING PURPOSES	##########################
	#li a7, 11
	#li a0, 0xA
	#ecall
	
	# Test1: TYPE1_Data and TYPE2_Data initialization
	#la a1, TYPE1_Data
	#la a1, TYPE2_Data
	#addi a1, a1, 89
	#lb a0, (a1)
	#li a7, 1
	#ecall
	
	
	# Test2: Store user input of Pokemon ID to variables
	#la a5, POKEMON1_ID
	#la a5, POKEMON2_ID
	#lb a0, (a5)
	#li a7, 1
	#ecall
	
	# Test3: Determining Pokemon ID type
	#la a5, POKEMON1_TYPE1
	#la a5, POKEMON1_TYPE2
	#la a5, POKEMON2_TYPE1
	#la a5, POKEMON2_TYPE2
	#lb a0, (a5)
	#li a7, 1
	#ecall
	
	# Test4: Compute_PokemonType_Score 
	#fsub.s fa0, fa0, fa0
	#la x10, POKEMON1_Final_Score
	#li a7, 2
	#flw fa0, (x10)
	#ecall
	
	#li a7, 11
	#li a0, 0xA
	#ecall
	
	#fsub.s fa0, fa0, fa0
	#la x10, POKEMON2_Final_Score
	#li a7, 2
	#flw fa0, (x10)
	#ecall
	##########################	FOR TESTING PURPOSES	##########################
	
		
	# Return 0
	li a7, 10
	ecall 

Compute_PokemonType_Score:	
	# Get effectiveness against the 1st type of the opponent's pokemon
	la x13, Effectiveness_Score
	
	lb x14, (x10)
	lb x15, (x11)
	addi x14, x14, -1
	addi x15, x15, -1
	li x16, 14 # 14 elements per row 
	
	mul x14, x14, x16
	add x14, x14, x15 # Index of the float element
	
	li x16, 4 # 4 bytes per float element
	mul x14, x14, x16
	
	add x13, x13, x14 # Final address
	
	flw f10, (x13)
	
	# Get effectiveness against the 2st type of the opponent's pokemon
	la x13, Effectiveness_Score
	
	lb x14, (x10)
	lb x15, (x12)
	 
	beqz x15, Skip # Skip if 2nd type is 0 (None)
	
	addi x14, x14, -1
	addi x15, x15, -1
	li x16, 14 # 14 elements per row 
	
	mul x14, x14, x16
	add x14, x14, x15 # Index of the float element
	
	li x16, 4 # 4 bytes per float element
	mul x14, x14, x16
	
	add x13, x13, x14 # Final address
	
	# Multiply
	flw f11, (x13)
	fmul.s f10, f10, f11
	
	Skip:
		nop
	
	ret

	
