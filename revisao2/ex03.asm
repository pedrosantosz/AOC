.data
	string: .space 100

.text
	la $t0, string			# endereco da string
	li $t1, 10			# nova linha
	
	li $v0, 8			# le string
	move $a0, $t0			# a0 = endereco da string
	li $a1, 40			# a1 = tamanho da string
	syscall
	
percorreString:
	lb $t2, ($t0)			# carrega caractere
		
	beq $t1, $t2, fimPercorre	# eh nova linha?
	
# eh minuscula?
	slti $t4, $t2, 123		# caractere < 123?
	beq $t4, $zero, naoMaiuscula
	
	slti $t4, $t2, 97		# caractere < 97?
	bne $t4, $zero, naoMaiuscula
	
	# caso falhe nos condicionais, eh minuscula
	
	addi $t2, $t2, -32		# caractere - 32
	j fimTeste
	
# eh maiuscula?
naoMaiuscula:
	slti $t4, $t2, 91		# caractere < 91?
	beq $t4, $zero, fimTeste
	
	slti $t4, $t2, 65		# caractere < 65?
	bne $t4, $zero, fimTeste
	
	# caso falhe nos condicionais, eh maiuscula
	
	addi $t2, $t2, 32		# caractere + 32
	j fimTeste
	
fimTeste:
	sb $t2, ($t0)			# guarda o caractere
	addi $t0, $t0, 1		# proximo end de caractere da string
	j percorreString
	
fimPercorre:
	sb $zero, ($t0)			# troca o \n por \0
	
	li $v0, 4			# imprime string
	la $a0, string			# end da string
	syscall

	li $v0, 10			# fim do programa
	syscall