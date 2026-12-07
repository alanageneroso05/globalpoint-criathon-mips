.data
############################
# GLOBALPOINT - ESTUFA EM MARTE
############################
titulo: .asciiz "\n===== GLOBALPOINT - ESTUFA EM MARTE =====\n"
alface: .asciiz "Alface"
rucula: .asciiz "Rucula"
.align 2
nomes: .word alface,rucula
tempIdeal: .word 20,19
umidIdeal: .word 70,65
luzIdeal: .word 60,70
diasCultivo: .word 3,2
tolerancias: .word 4,10,15
# Cada periodo: Tmin,Tmax,Umin,Umax,Lmin,Lmax
# Faixas didaticas, nao previsoes meteorologicas.
clima: .word -110,-80,40,90,0,0
       .word -80,-30,5,40,10,70
       .word -30,20,0,5,60,100
       .word -80,-30,5,40,0,0
# Estado persistente: alimento, dia, Sol, hora, 3 internos, 6 equipamentos
estadoSalvo: .word 0,1,1,0,20,70,60,0,0,0,0,0,0
externos: .space 12
fixos: .space 12
ideais: .space 12
necessidades: .space 24
acoes: .space 24
# Registro: Sol,hora,alimento,dia,3 externos,3 internos antes,
# 3 internos depois,6 estados dos equipamentos,6 acoes,estado geral
registro: .space 104
semente: .word 1
modo: .word 0
buffer: .space 64
arquivo: .asciiz "globalpoint_estado_v5.dat"
arquivoLog: .asciiz "globalpoint_registros_v5.dat"
msgMenu: .asciiz "\n1 - Iniciar ou retomar simulacao\n2 - Testar com valores externos fixos\n0 - Encerrar\nOpcao: "
msgAvancar: .asciiz "\n1 - Avancar uma hora\n0 - Encerrar simulacao\nOpcao: "
msgInicio: .asciiz "Sol inicial (1 a 65536): "
msgTemp: .asciiz "Temperatura externa (-153 a 20): "
msgUmid: .asciiz "Umidade externa (0 a 100): "
msgLuz: .asciiz "Luminosidade externa (0 a 100): "
msgPlanta: .asciiz "\nAlimento plantado: "
msgDia: .asciiz "\nDia de cultivo: "
msgDe: .asciiz " de "
msgSol: .asciiz "\nSol marciano: "
msgHora: .asciiz "\nHorario: "
msgZero: .asciiz "0"
msgMin: .asciiz ":00\n"
msgIdeal: .asciiz "\n--- VALORES IDEAIS ---"
msgExterno: .asciiz "\n--- CONDICOES EXTERNAS ---"
msgDepois: .asciiz "\n--- CONDICOES INTERNAS APOS CONTROLE ---"
msgEquip: .asciiz "\n--- DECISOES DOS EQUIPAMENTOS ---"
msgGeral: .asciiz "\nEstado Geral: "
msgFim: .asciiz "\n===== FIM DA EXECUCAO =====\n"
msgColheita: .asciiz "\nCICLO CONCLUIDO! NOVO CULTIVO INICIADO.\n"
msgSalvo: .asciiz "\nEstado salvo.\n"
msgErroArquivo: .asciiz "\nAVISO: Falha ao salvar arquivo.\n"
msgErroAbr: .asciiz "\n[abrir retornou: "
msgErroGrav: .asciiz "\n[gravar retornou: "
msgErroNome: .asciiz "  arquivo: "
erro: .asciiz "\nVALOR INVALIDO! TENTE NOVAMENTE.\n"
linha: .asciiz "\n----------------------------------------\n"
txtTemp: .asciiz "\nTemperatura: "
txtUmid: .asciiz "\nUmidade: "
txtLuz: .asciiz "\nLuminosidade: "
graus: .asciiz " C"
perc: .asciiz "%"
txtVent: .asciiz "\nVentilacao: "
txtAquec: .asciiz "\nAquecedor: "
txtIrr: .asciiz "\nIrrigacao: "
txtDesu: .asciiz "\nDesumidificador: "
txtIlum: .asciiz "\nIluminacao: "
txtCob: .asciiz "\nCobertura: "
ligar: .asciiz "LIGAR"
desligar: .asciiz "DESLIGAR"
manterLigado: .asciiz "MANTER LIGADO"
manterDesligado: .asciiz "MANTER DESLIGADO"
perfeito: .asciiz "PERFEITO"
atencao: .asciiz "ATENCAO"
critico: .asciiz "CRITICO"
.align 2
nomesSensores: .word txtTemp,txtUmid,txtLuz
unidades: .word graus,perc,perc
nomesEquip: .word txtVent,txtAquec,txtIrr,txtDesu,txtIlum,txtCob
nomesAcoes: .word manterDesligado,ligar,desligar,manterLigado
nomesEstados: .word perfeito,atencao,critico
.text
.globl main
main:
    la $a0,titulo
    jal imprimir
    jal carregar_estado
    bne $v0,$zero,menu
    la $a0,msgInicio
    li $a1,1
    li $a2,65536
    jal ler_inteiro
    sw $v0,estadoSalvo+8
menu:
    la $a0,msgMenu
    li $a1,0
    li $a2,2
    jal ler_inteiro
    beq $v0,$zero,fim
    sw $v0,modo
    li $t0,2
    bne $v0,$t0,ciclo
    la $a0,msgTemp
    li $a1,-153
    li $a2,20
    jal ler_inteiro
    sw $v0,fixos
    la $a0,msgUmid
    li $a1,0
    li $a2,100
    jal ler_inteiro
    sw $v0,fixos+4
    la $a0,msgLuz
    li $a1,0
    li $a2,100
    jal ler_inteiro
    sw $v0,fixos+8
############################
# CICLO PRINCIPAL: 24 HORAS
############################
ciclo:
    lw $s0,estadoSalvo
    lw $s1,estadoSalvo+4
    sll $t6,$s0,2
    la $t0,diasCultivo
    addu $t0,$t0,$t6
    lw $s2,0($t0)
    la $t0,tempIdeal
    addu $t0,$t0,$t6
    lw $s3,0($t0)
    la $t0,umidIdeal
    addu $t0,$t0,$t6
    lw $s4,0($t0)
    la $t0,luzIdeal
    addu $t0,$t0,$t6
    lw $s5,0($t0)
    sw $s3,ideais
    sw $s4,ideais+4
    sw $s5,ideais+8
    lw $s7,estadoSalvo+8
    li $t0,65537
    divu $s7,$t0
    mfhi $t0
    sw $t0,semente
    lw $s6,estadoSalvo+12
    # Reconstituir a sequencia do Sol ate a hora salva.
    # Cada hora consome tres sorteios, mesmo quando a faixa e fixa.
    li $t0,3
    mul $s6,$s6,$t0
reconstituir_sorteio:
    beq $s6,$zero,reconstituir_fim
    li $a0,0
    li $a1,0
    jal gerar_aleatorio
    addiu $s6,$s6,-1
    j reconstituir_sorteio
reconstituir_fim:
    lw $s6,estadoSalvo+12
hora_loop:
    sw $s6,estadoSalvo+12
    jal cabecalho
    la $a0,msgIdeal
    jal imprimir
    la $a0,ideais
    jal mostrar_sensores
    lw $t0,modo
    li $t1,2
    beq $t0,$t1,clima_fixo
    jal sortear_clima
    j clima_pronto
clima_fixo:
    jal sortear_clima # manter a sequencia do Sol mesmo no modo fixo
    la $a0,fixos
    la $a1,externos
    li $a2,3
    jal copiar_vetor
clima_pronto:
    la $a0,msgExterno
    jal imprimir
    la $a0,externos
    jal mostrar_sensores
    # Influencia externa: interno aproxima-se do externo em 1/8.
    jal influencia_externa
    # Salvar dados do registro antes de atuar.
    sw $s7,registro
    sw $s6,registro+4
    sw $s0,registro+8
    sw $s1,registro+12
    la $a0,externos
    la $a1,registro+16
    li $a2,3
    jal copiar_vetor
    la $a0,estadoSalvo+16
    la $a1,registro+28
    li $a2,3
    jal copiar_vetor
    jal controlar_equipamentos
    jal corrigir_interno
    la $a0,msgDepois
    jal imprimir
    la $a0,estadoSalvo+16
    jal mostrar_sensores
    # Estado Geral compara EXTERNOS aos ideais, conforme especificacao.
    jal avaliar_geral
    sw $v0,registro+100
    sll $t0,$v0,2
    la $t1,nomesEstados
    addu $t1,$t1,$t0
    lw $t2,0($t1)
    la $a0,msgGeral
    li $v0,4
    syscall
    move $a0,$t2
    jal imprimir
    la $a0,linha
    jal imprimir
    la $a0,estadoSalvo+16
    la $a1,registro+40
    li $a2,3
    jal copiar_vetor
    la $a0,estadoSalvo+28
    la $a1,registro+52
    li $a2,6
    jal copiar_vetor
    la $a0,acoes
    la $a1,registro+76
    li $a2,6
    jal copiar_vetor
    jal registrar_leitura
    addiu $s6,$s6,1
    blt $s6,24,salvar_hora
    # Avancar o cultivo somente depois das 24 leituras.
    addiu $s7,$s7,1
    sw $s7,estadoSalvo+8
    sw $zero,estadoSalvo+12
    blt $s1,$s2,avancar_dia
    li $t0,1
    subu $s0,$t0,$s0
    sw $s0,estadoSalvo
    li $s1,1
    la $a0,msgColheita
    jal imprimir
    j salvar_dia
avancar_dia:
    addiu $s1,$s1,1
salvar_dia:
    sw $s1,estadoSalvo+4
    jal salvar_estado
    j aguardar_novo_dia
salvar_hora:
    # Guardar a proxima hora para retomar sem repetir o registro.
    sw $s6,estadoSalvo+12
    jal salvar_estado
    la $a0,msgAvancar
    li $a1,0
    li $a2,1
    jal ler_inteiro
    beq $v0,$zero,fim
    j hora_loop
aguardar_novo_dia:
    la $a0,msgAvancar
    li $a1,0
    li $a2,1
    jal ler_inteiro
    beq $v0,$zero,fim
    j ciclo
fim:
    la $a0,msgFim
    jal imprimir
    li $v0,10
    syscall
############################
# SAIDA E VETORES
############################
imprimir:
    li $v0,4
    syscall
    jr $ra
cabecalho:
    la $a0,msgPlanta
    li $v0,4
    syscall
    sll $t0,$s0,2
    la $t1,nomes
    addu $t1,$t1,$t0
    lw $a0,0($t1)
    syscall
    la $a0,msgDia
    syscall
    move $a0,$s1
    li $v0,1
    syscall
    la $a0,msgDe
    li $v0,4
    syscall
    move $a0,$s2
    li $v0,1
    syscall
    la $a0,msgSol
    li $v0,4
    syscall
    move $a0,$s7
    li $v0,1
    syscall
    la $a0,msgHora
    li $v0,4
    syscall
    bge $s6,10,hora_num
    la $a0,msgZero
    syscall
hora_num:
    move $a0,$s6
    li $v0,1
    syscall
    la $a0,msgMin
    li $v0,4
    syscall
    jr $ra
# a0 = endereco do vetor de tres sensores
mostrar_sensores:
    move $t3,$a0
    li $t0,0
mostrar_loop:
    la $t1,nomesSensores
    addu $t1,$t1,$t0
    lw $a0,0($t1)
    li $v0,4
    syscall
    addu $t1,$t3,$t0
    lw $a0,0($t1)
    li $v0,1
    syscall
    la $t1,unidades
    addu $t1,$t1,$t0
    lw $a0,0($t1)
    li $v0,4
    syscall
    addiu $t0,$t0,4
    blt $t0,12,mostrar_loop
    jr $ra
# a0 = origem, a1 = destino, a2 = quantidade de palavras
copiar_vetor:
    beq $a2,$zero,copia_fim
    lw $t0,0($a0)
    sw $t0,0($a1)
    addiu $a0,$a0,4
    addiu $a1,$a1,4
    addiu $a2,$a2,-1
    j copiar_vetor
copia_fim:
    jr $ra
############################
# SORTEIO: SOL MARCIANO COMO SEMENTE
############################
# a0 = minimo, a1 = maximo, v0 = valor na faixa inclusiva
gerar_aleatorio:
    lw $t0,semente
    li $t1,75
    mult $t0,$t1
    mflo $t0
    addiu $t0,$t0,74
    li $t1,65537
    div $t0,$t1
    mfhi $t0
    sw $t0,semente
    subu $t1,$a1,$a0
    addiu $t1,$t1,1
    div $t0,$t1
    mfhi $v0
    addu $v0,$v0,$a0
    jr $ra
sortear_clima:
    # Hora / 6 determina o periodo (0 a 3).
    # Pilha preserva ra e os ponteiros durante chamadas.
    addiu $sp,$sp,-16
    sw $ra,12($sp)
    sw $s0,8($sp)
    sw $s1,4($sp)
    sw $s2,0($sp)
    li $t0,6
    div $s6,$t0
    mflo $t0
    li $t1,24
    mult $t0,$t1
    mflo $t0
    la $s0,clima
    addu $s0,$s0,$t0
    la $s1,externos
    li $s2,3
sorteio_loop:
    lw $a0,0($s0)
    lw $a1,4($s0)
    jal gerar_aleatorio
    sw $v0,0($s1)
    addiu $s0,$s0,8
    addiu $s1,$s1,4
    addiu $s2,$s2,-1
    bgtz $s2,sorteio_loop
    lw $s2,0($sp)
    lw $s1,4($sp)
    lw $s0,8($sp)
    lw $ra,12($sp)
    addiu $sp,$sp,16
    jr $ra
############################
# AMBIENTE INTERNO E EQUIPAMENTOS
############################
influencia_externa:
    li $t0,0
    la $t1,externos
    la $t2,estadoSalvo+16
influencia_loop:
    addu $t3,$t1,$t0
    lw $t4,0($t3)
    addu $t3,$t2,$t0
    lw $t5,0($t3)
    subu $t4,$t4,$t5
    li $t6,8
    div $t4,$t6
    mflo $t4
    addu $t5,$t5,$t4
    sw $t5,0($t3)
    addiu $t0,$t0,4
    blt $t0,12,influencia_loop
    jr $ra
controlar_equipamentos:
    addiu $sp,$sp,-16
    sw $ra,12($sp)
    sw $s0,8($sp)
    sw $s1,4($sp)
    sw $s2,0($sp)
    # Comparar internos ao ideal exato, um par por sensor.
    lw $t0,estadoSalvo+16
    lw $t1,estadoSalvo+20
    lw $t2,estadoSalvo+24
    slt $t3,$s3,$t0
    sw $t3,necessidades
    slt $t3,$t0,$s3
    sw $t3,necessidades+4
    slt $t3,$t1,$s4
    sw $t3,necessidades+8
    slt $t3,$s4,$t1
    sw $t3,necessidades+12
    slt $t3,$t2,$s5
    sw $t3,necessidades+16
    slt $t3,$s5,$t2
    sw $t3,necessidades+20
    la $a0,msgEquip
    jal imprimir
    li $s0,0
    la $s1,estadoSalvo+28
    la $s2,necessidades
controle_loop:
    la $t0,nomesEquip
    addu $t0,$t0,$s0
    lw $a0,0($t0)
    jal imprimir
    addu $a0,$s1,$s0
    addu $t0,$s2,$s0
    lw $a1,0($t0)
    jal decisao
    la $t0,acoes
    addu $t0,$t0,$s0
    sw $v0,0($t0)
    sll $t1,$v0,2
    la $t0,nomesAcoes
    addu $t0,$t0,$t1
    lw $a0,0($t0)
    jal imprimir
    addiu $s0,$s0,4
    blt $s0,24,controle_loop
    lw $s2,0($sp)
    lw $s1,4($sp)
    lw $s0,8($sp)
    lw $ra,12($sp)
    addiu $sp,$sp,16
    jr $ra
# a0 = endereco do estado, a1 = necessidade (0/1)
# v0 = 2*estado_anterior + necessidade: 0 manter off, 1 ligar,
# 2 desligar, 3 manter on.
decisao:
    lw $t0,0($a0)
    sll $v0,$t0,1
    addu $v0,$v0,$a1
    sw $a1,0($a0)
    jr $ra
# Atuadores aproximam os internos do ideal, sem ultrapassa-lo.
# Passo maximo por hora: 8 C, 10 pontos de umidade, 15 de luz.
corrigir_interno:
    addiu $sp,$sp,-8
    sw $ra,4($sp)
    lw $a0,estadoSalvo+16
    move $a1,$s3
    li $a2,8
    jal ajustar
    sw $v0,estadoSalvo+16
    lw $a0,estadoSalvo+20
    move $a1,$s4
    li $a2,10
    jal ajustar
    sw $v0,estadoSalvo+20
    lw $a0,estadoSalvo+24
    move $a1,$s5
    li $a2,15
    jal ajustar
    sw $v0,estadoSalvo+24
    lw $ra,4($sp)
    addiu $sp,$sp,8
    jr $ra
ajustar:
    subu $t0,$a1,$a0
    bgt $t0,$a2,ajuste_subir
    subu $t1,$zero,$a2
    blt $t0,$t1,ajuste_descer
    move $v0,$a1
    jr $ra
ajuste_subir:
    addu $v0,$a0,$a2
    jr $ra
ajuste_descer:
    subu $v0,$a0,$a2
    jr $ra
############################
# ESTADO GERAL
############################
# a0 = medido, a1 = ideal, a2 = tolerancia
# v0 = 0 perfeito, 1 atencao, 2 critico
classificar:
    subu $t0,$a0,$a1
    beq $t0,$zero,estado_perfeito
    bgez $t0,classificar_limite
    subu $t0,$zero,$t0
classificar_limite:
    ble $t0,$a2,estado_atencao
    li $v0,2
    jr $ra
estado_perfeito:
    li $v0,0
    jr $ra
estado_atencao:
    li $v0,1
    jr $ra
avaliar_geral:
    addiu $sp,$sp,-16
    sw $ra,12($sp)
    sw $s0,8($sp)
    sw $s1,4($sp)
    sw $s2,0($sp)
    li $s0,0
    li $s1,0 # quantidade de valores exatos
    li $s2,0 # quantidade fora da tolerancia
avaliar_loop:
    la $t0,externos
    addu $t0,$t0,$s0
    lw $a0,0($t0)
    la $t0,ideais
    addu $t0,$t0,$s0
    lw $a1,0($t0)
    la $t0,tolerancias
    addu $t0,$t0,$s0
    lw $a2,0($t0)
    jal classificar
    bne $v0,$zero,avaliar_critico
    addiu $s1,$s1,1
avaliar_critico:
    li $t0,2
    bne $v0,$t0,avaliar_proximo
    addiu $s2,$s2,1
avaliar_proximo:
    addiu $s0,$s0,4
    blt $s0,12,avaliar_loop
    li $v0,1
    li $t0,3
    beq $s1,$t0,geral_perfeito
    beq $s2,$t0,geral_critico
    j geral_retorno
geral_perfeito:
    li $v0,0
    j geral_retorno
geral_critico:
    li $v0,2
geral_retorno:
    lw $s2,0($sp)
    lw $s1,4($sp)
    lw $s0,8($sp)
    lw $ra,12($sp)
    addiu $sp,$sp,16
    jr $ra
############################
# PERSISTENCIA E HISTORICO
############################
carregar_estado:
    # Garante que o arquivo exista (vazio) para a leitura nao falhar.
    li $v0,13
    la $a0,arquivo
    li $a1,9
    li $a2,0
    syscall
    bltz $v0,toque_fim
    move $a0,$v0
    li $v0,16
    syscall
toque_fim:
    li $v0,13
    la $a0,arquivo
    li $a1,0
    li $a2,0
    syscall
    bltz $v0,carregar_falha
    move $t8,$v0
    li $t7,0
ler_ultimo:
    # Le registros de 52 bytes ate o fim; fica o ultimo em "registro".
    move $a0,$t8
    la $a1,registro
    li $a2,52
    li $v0,14
    syscall
    bne $v0,52,ler_fim
    addiu $t7,$t7,1
    j ler_ultimo
ler_fim:
    move $a0,$t8
    li $v0,16
    syscall
    beq $t7,$zero,carregar_falha
    lw $t0,registro
    bltz $t0,carregar_falha
    bgt $t0,1,carregar_falha
    lw $t1,registro+4
    blez $t1,carregar_falha
    sll $t2,$t0,2
    la $t3,diasCultivo
    addu $t3,$t3,$t2
    lw $t3,0($t3)
    bgt $t1,$t3,carregar_falha
    lw $t0,registro+8
    blez $t0,carregar_falha
    lw $t0,registro+12
    bltz $t0,carregar_falha
    bgt $t0,23,carregar_falha
    # Validar condicoes internas recuperadas.
    lw $t0,registro+16
    blt $t0,-153,carregar_falha
    bgt $t0,20,carregar_falha
    lw $t0,registro+20
    bltz $t0,carregar_falha
    bgt $t0,100,carregar_falha
    lw $t0,registro+24
    bltz $t0,carregar_falha
    bgt $t0,100,carregar_falha
    # Validar os seis estados binarios.
    li $t0,28
validar_equip:
    la $t1,registro
    addu $t1,$t1,$t0
    lw $t2,0($t1)
    bltz $t2,carregar_falha
    bgt $t2,1,carregar_falha
    addiu $t0,$t0,4
    blt $t0,52,validar_equip
    addiu $sp,$sp,-8
    sw $ra,4($sp)
    la $a0,registro
    la $a1,estadoSalvo
    li $a2,13
    jal copiar_vetor
    lw $ra,4($sp)
    addiu $sp,$sp,8
    li $v0,1
    jr $ra
carregar_falha:
    move $v0,$zero
    jr $ra
salvar_estado:
    addiu $sp,$sp,-8
    sw $ra,4($sp)
    la $a0,arquivo
    la $a1,estadoSalvo
    li $a2,52
    li $a3,9
    jal escrever_arquivo
    beq $v0,$zero,salvar_fim
    la $a0,msgSalvo
    jal imprimir
salvar_fim:
    lw $ra,4($sp)
    addiu $sp,$sp,8
    jr $ra
registrar_leitura:
    la $a0,arquivoLog
    la $a1,registro
    li $a2,104
    li $a3,9
    j escrever_arquivo
# a0 nome, a1 buffer, a2 bytes, a3 flag MARS (1 sobrescrever, 9 anexar)
# v0 = 1 sucesso, 0 falha
escrever_arquivo:
    addiu $sp,$sp,-16
    sw $ra,12($sp)
    sw $a1,8($sp)       # endereco dos dados
    sw $a2,4($sp)       # quantidade de bytes
    sw $a0,0($sp)       # nome do arquivo (para o diagnostico)
    move $a1,$a3        # flag: 1 sobrescreve/cria; 9 acrescenta/cria
    li $a2,0            # modo ignorado pelo MARS
    li $v0,13           # abrir arquivo
    syscall
    bltz $v0,escrever_abertura_falha
    sw $v0,0($sp)       # guardar descritor

    move $a0,$v0
    lw $a1,8($sp)
    lw $a2,4($sp)
    li $v0,15           # gravar dados
    syscall

    # Conferir a quantidade gravada ANTES de fechar o arquivo.
    lw $t0,4($sp)
    bne $v0,$t0,escrever_gravacao_falha

    lw $a0,0($sp)
    li $v0,16           # fechar arquivo
    syscall
    li $v0,1
    j escrever_fim

escrever_gravacao_falha:
    move $t9,$v0        # retorno da gravacao (diagnostico)
    lw $a0,0($sp)
    li $v0,16           # fechar mesmo quando a gravacao falha
    syscall
    la $a0,msgErroGrav
    jal imprimir
    move $a0,$t9
    li $v0,1
    syscall
    j escrever_falha_comum

escrever_abertura_falha:
    move $t9,$v0        # retorno da abertura (diagnostico)
    la $a0,msgErroAbr
    jal imprimir
    move $a0,$t9
    li $v0,1
    syscall
    la $a0,msgErroNome
    jal imprimir
    lw $a0,0($sp)
    jal imprimir
escrever_falha_comum:
    la $a0,msgErroArquivo
    jal imprimir
    move $v0,$zero

escrever_fim:
    lw $ra,12($sp)
    addiu $sp,$sp,16
    jr $ra
############################
# ENTRADA VALIDADA (STRING PARA INTEIRO)
############################
# a0 prompt, a1 minimo, a2 maximo; v0 resultado
ler_inteiro:
    addiu $sp,$sp,-16
    sw $ra,12($sp)
    sw $s0,8($sp)
    sw $s1,4($sp)
    sw $s2,0($sp)
    move $s0,$a0
    move $s1,$a1
    move $s2,$a2
ler_repetir:
    move $a0,$s0
    jal imprimir
    la $a0,buffer
    li $a1,64
    li $v0,8
    syscall
    la $t0,buffer
    li $t1,0
    li $t2,0
    li $t3,0
    lbu $t4,0($t0)
    bne $t4,45,ler_digito
    li $t2,1
    addiu $t0,$t0,1
ler_digito:
    lbu $t4,0($t0)
    beq $t4,10,ler_limites
    beq $t4,13,ler_limites
    beq $t4,$zero,ler_limites
    addiu $t4,$t4,-48
    bltz $t4,ler_erro
    bgt $t4,9,ler_erro
    bgt $t1,6553,ler_erro
    li $t5,10
    mult $t1,$t5
    mflo $t1
    addu $t1,$t1,$t4
    addiu $t3,$t3,1
    bgt $t3,5,ler_erro
    addiu $t0,$t0,1
    j ler_digito
ler_limites:
    beq $t3,$zero,ler_erro
    beq $t2,$zero,ler_intervalo
    subu $t1,$zero,$t1
ler_intervalo:
    blt $t1,$s1,ler_erro
    bgt $t1,$s2,ler_erro
    move $v0,$t1
    lw $s2,0($sp)
    lw $s1,4($sp)
    lw $s0,8($sp)
    lw $ra,12($sp)
    addiu $sp,$sp,16
    jr $ra
ler_erro:
    la $a0,erro
    jal imprimir
    j ler_repetir