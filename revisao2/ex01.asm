.data
	vetor1: .space 20
	vetor2: .space 20
	vetorR: .space 40
	
	tamanho: .word 5
	tamanhoR: .word 10
	
.text
	lw $t0, tamanho
	li $t1, 0			# contador = 0
	
	la $t2, vetor1			# endereco do comeco de vetor1

# leitura do vetor 1

loop1:
	beq $t0, $t1, fimloop1		# contador == tamanho ?
	
	li $v0, 5			# le inteiro
	syscall
	
	sw $v0, ($t2)			# guarda o valor no vetor1

	addi $t1, $t1, 1		# contador++	
	addi $t2, $t2, 4		# proximo endereco do vetor
	
	j loop1				# repete o laco
	
fimloop1:
	li $t1, 0			# reseta o contador
	la $t2, vetor2

# leitura do vetor 2
	
loop2:
	beq $t0, $t1, fimloop2		# contador == tamanho ?
	
	li $v0, 5			# le inteiro
	syscall
	
	sw $v0, ($t2)			# guarda o valor no vetor2
	
	addi $t1, $t1, 1		# contador++	
	addi $t2, $t2, 4		# proximo endereco do vetor
	
	j loop2				# repete o laco
	
fimloop2:
	li $t1, 0			# reseta o contador
	la $t2, vetor1			# endereco de v1
	la $t3, vetorR			# endereco de vR

# armazenando o vetor 1 em vR
percorreV1:
	beq $t0, $t1, fimPercorreV1	# contador == tamanho?
	
	lw $t4, ($t2)			# carrega o valor do vetor
	sw $t4, ($t3)			# guarda no vetor de resposta
	
	addi $t2, $t2, 4		# proximo endereco de v1
	addi $t3, $t3, 4		# proximo endereco de vR
	
	addi $t1, $t1, 1		# contador++
	
	j percorreV1
	
fimPercorreV1:
	li $t1, 0			# reseta o contador
	la $t2, vetor2			# endereco de v2
	
# armazenando o v2 em vR
percorreV2:
	beq $t0, $t1, fimPercorreV2	# contador == tamanho?
	
	lw $t4, ($t2)			# carrega o valor do vetor
	sw $t4, ($t3)			# guarda no vetor de resposta
	
	addi $t2, $t2, 4		# proximo endereco de v2
	addi $t3, $t3, 4		# proximo endereco de vR
	
	addi $t1, $t1, 1		# contador++
	
	j percorreV2 
	
fimPercorreV2:
	lw, $t0, tamanhoR
	li, $t1, 0
	la $t2, vetorR

# imprimindo vR
imprime:
	beq $t0, $t1, fim		# contador == tamanho?
	
	li $v0, 1			# imprime inteiro
	lw $a0, ($t2)			# carrega o valor do vetor
	syscall
	
	addi $t2, $t2, 4		# proximo endereco de vR
	
	addi $t1, $t1, 1		# contador++
	
	j imprime

fim: