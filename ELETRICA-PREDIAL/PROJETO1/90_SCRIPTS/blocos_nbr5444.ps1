# ============================================================================
# BIBLIOTECA DE BLOCOS — SIMBOLOGIA NBR-5444 / MUSSOI
# Geometria definida em MILIMETROS DE PAPEL. Os blocos sao inseridos com
# escala = denominador da escala do desenho (50 para 1:50), de modo que saem
# do plotter no tamanho desenhado aqui.
#
# Convencao de orientacao das tomadas: o APICE do triangulo fica no ponto de
# insercao (sobre a parede) e o simbolo abre para DENTRO do ambiente.
# Rotacao 0 = parede embaixo, ambiente em cima.
# ============================================================================

function DefinirBlocosNBR {

  # ---------------------------------------------------------- ILUMINACAO
  # Ponto de luz no teto: circulo com diametro horizontal e meia-vertical
  # inferior. Os textos (potencia / qtd | comando) sao escritos por fora.
  # 4,2 mm de raio (e nao 3,0): com 6 mm de diametro a potencia, o circuito e a
  # letra de comando nao cabiam dentro e saiam por cima do contorno.
  DXF_BlocoIni 'LUZ_TETO' 0 0
    DXF_Circulo 0 0 3.2 '0' 256
    DXF_Linha -3.2 0 3.2 0 '0' 256
    DXF_Linha 0 0 0 -3.2 '0' 256
  DXF_BlocoFim

  # Arandela (ponto de luz na parede): circulo duplo + cruz
  DXF_BlocoIni 'LUZ_PAREDE' 0 0
    DXF_Circulo 0 0 3.0 '0' 256
    DXF_Circulo 0 0 2.4 '0' 256
    DXF_Linha -2.4 0 2.4 0 '0' 256
    DXF_Linha 0 0 0 -2.4 '0' 256
  DXF_BlocoFim

  # Luminaria fluorescente / LED tubular: retangulo com eixo
  DXF_BlocoIni 'LUZ_TUBULAR' 0 0
    DXF_Poli @(@((-5),(-1.4)),@((5),(-1.4)),@((5),(1.4)),@((-5),(1.4))) '0' $true
    DXF_Linha -5 0 5 0 '0' 256
  DXF_BlocoFim

  # Luminaria de galpao (highbay): circulo com X
  DXF_BlocoIni 'LUZ_HIGHBAY' 0 0
    DXF_Circulo 0 0 3.4 '0' 256
    DXF_Linha -2.40 -2.40 2.40 2.40 '0' 256
    DXF_Linha -2.40 2.40 2.40 -2.40 '0' 256
  DXF_BlocoFim

  # ------------------------------------------------------------- TOMADAS
  # A BASE fica sobre a parede (no ponto de insercao) e o APICE aponta para
  # dentro do ambiente, no sentido +Y. Era o contrario e o simbolo apontava
  # para dentro da alvenaria.
  $tw = 2.4   # meia-largura da base
  $th = 4.6   # altura (base -> apice)

  DXF_BlocoIni 'TOM_BAIXA' 0 0
    DXF_Poli @(@((-$tw),0),@(($tw),0),@(0,($th))) '0' $true
  DXF_BlocoFim

  # media: metade direita preenchida
  DXF_BlocoIni 'TOM_MEDIA' 0 0
    DXF_Poli @(@((-$tw),0),@(($tw),0),@(0,($th))) '0' $true
    DXF_Solido 0 0 $tw 0 0 $th 0 $th '0' 256
  DXF_BlocoFim

  # alta: totalmente preenchida
  DXF_BlocoIni 'TOM_ALTA' 0 0
    DXF_Poli @(@((-$tw),0),@(($tw),0),@(0,($th))) '0' $true
    DXF_Solido (-$tw) 0 $tw 0 0 $th 0 $th '0' 256
  DXF_BlocoFim

  DXF_BlocoIni 'TOM_PISO' 0 0
    DXF_Poli @(@((-$tw-0.6),0),@(($tw+0.6),0),@(($tw+0.6),($th+0.6)),@((-$tw-0.6),($th+0.6))) '0' $true
    DXF_Poli @(@((-$tw+0.3),(0.6)),@(($tw-0.3),(0.6)),@(0,($th))) '0' $true
  DXF_BlocoFim

  # TUE: triangulo cheio, maior, com traco de identificacao no apice
  DXF_BlocoIni 'TOM_TUE' 0 0
    DXF_Poli @(@((-$tw-0.5),0),@(($tw+0.5),0),@(0,($th+0.5))) '0' $true
    DXF_Solido (-$tw-0.5) 0 ($tw+0.5) 0 0 ($th+0.5) 0 ($th+0.5) '0' 256
    DXF_Linha 0 ($th+1.1) 0 ($th+2.6) '0' 256
  DXF_BlocoFim

  # -------------------------------------------------------- INTERRUPTORES
  DXF_BlocoIni 'INT_SIMPLES' 0 0
    DXF_Circulo 0 0 1.5 '0' 256
  DXF_BlocoFim

  DXF_BlocoIni 'INT_DUPLO' 0 0
    DXF_Circulo 0 0 1.5 '0' 256
    DXF_Linha 0 -1.5 0 1.5 '0' 256
  DXF_BlocoFim

  DXF_BlocoIni 'INT_TRIPLO' 0 0
    DXF_Circulo 0 0 1.5 '0' 256
    DXF_Linha -1.5 0 1.5 0 '0' 256
    DXF_Linha -1.06 -1.06 1.06 1.06 '0' 256
  DXF_BlocoFim

  # Paralelo (three-way): circulo com traco diagonal saindo
  DXF_BlocoIni 'INT_PARALELO' 0 0
    DXF_Circulo 0 0 1.5 '0' 256
    DXF_Linha 1.06 1.06 3.0 3.0 '0' 256
  DXF_BlocoFim

  # Sensor de presenca: quadrado com circulo dentro
  DXF_BlocoIni 'SENSOR_PRES' 0 0
    DXF_Poli @(@((-2.1),(-2.1)),@((2.1),(-2.1)),@((2.1),(2.1)),@((-2.1),(2.1))) '0' $true
    DXF_Circulo 0 0 1.5 '0' 256
  DXF_BlocoFim

  # Fotocelula: semicirculo com tampa
  DXF_BlocoIni 'FOTOCELULA' 0 0
    DXF_Arco 0 0 2.1 180 360 '0' 256
    DXF_Linha -2.1 0 2.1 0 '0' 256
    DXF_Linha -1.3 -0.9 1.3 -0.9 '0' 256
  DXF_BlocoFim

  # -------------------------------------------------------------- QUADROS
  # Quadro terminal: retangulo preto cheio com tampa
  DXF_BlocoIni 'QUADRO_TERM' 0 0
    DXF_Linha -5.5 2.4 5.5 2.4 '0' 256
    DXF_Poli @(@((-5),(-2)),@((5),(-2)),@((5),(2)),@((-5),(2))) '0' $true
    DXF_Solido -5 -2 5 -2 -5 2 5 2 '0' 256
  DXF_BlocoFim

  # Quadro de distribuicao: retangulo com meia hachura diagonal
  DXF_BlocoIni 'QUADRO_DIST' 0 0
    DXF_Linha -5.5 2.4 5.5 2.4 '0' 256
    DXF_Poli @(@((-5),(-2)),@((5),(-2)),@((5),(2)),@((-5),(2))) '0' $true
    DXF_Solido -5 -2 5 -2 5 2 5 2 '0' 256
  DXF_BlocoFim

  # Quadro de medicao: retangulo com kWh
  DXF_BlocoIni 'QUADRO_MED' 0 0
    DXF_Poli @(@((-6),(-3)),@((6),(-3)),@((6),(3)),@((-6),(3))) '0' $true
    DXF_Circulo 0 0 2.0 '0' 256
    DXF_Texto 0 -0.8 'kWh' 1.4 '0' 'C'
  DXF_BlocoFim

  # ---------------------------------------------------------------- MOTOR
  DXF_BlocoIni 'MOTOR' 0 0
    DXF_Circulo 0 0 3.4 '0' 256
    DXF_Texto 0 -1.2 'M' 3.2 '0' 'C'
  DXF_BlocoFim

  DXF_BlocoIni 'AQUECEDOR' 0 0
    DXF_Poli @(@((-3.4),(-2.4)),@((3.4),(-2.4)),@((3.4),(2.4)),@((-3.4),(2.4))) '0' $true
    DXF_Linha -2.2 -1.2 2.2 -1.2 '0' 256
    DXF_Linha -2.2 0 2.2 0 '0' 256
    DXF_Linha -2.2 1.2 2.2 1.2 '0' 256
  DXF_BlocoFim

  # ================================================= SIMBOLOS DE UNIFILAR
  # Disjuntor: dois terminais com arco entre eles e tique no apice
  DXF_BlocoIni 'UNI_DISJ' 0 0
    DXF_Circulo -3.0 0 0.9 '0' 256
    DXF_Circulo 3.0 0 0.9 '0' 256
    DXF_Arco 0 -0.6 3.6 20 160 '0' 256
    DXF_Linha 0 3.0 0 4.2 '0' 256
  DXF_BlocoFim

  # Dispositivo DR: nucleo toroidal atravessado pelos condutores
  DXF_BlocoIni 'UNI_DR' 0 0
    DXF_Linha -1.2 -2.2 -1.2 2.2 '0' 256
    DXF_Linha 0.2 -2.2 0.2 2.2 '0' 256
    DXF_Linha 0.2 1.6 2.4 1.6 '0' 256
    DXF_Linha 2.4 1.6 2.4 -1.2 '0' 256
  DXF_BlocoFim

  # DPS: caixa com seta dupla (descarregador)
  DXF_BlocoIni 'UNI_DPS' 0 0
    DXF_Poli @(@((-1.8),(-3.2)),@((1.8),(-3.2)),@((1.8),(3.2)),@((-1.8),(3.2))) '0' $true
    DXF_Linha 0 3.2 0 1.4 '0' 256
    DXF_Poli @(@((-1.2),(1.4)),@((1.2),(1.4)),@(0,(-0.6))) '0' $true
    DXF_Solido -1.2 1.4 1.2 1.4 0 -0.6 0 -0.6 '0' 256
    DXF_Linha 0 -0.6 0 -3.2 '0' 256
  DXF_BlocoFim

  # Contator: dois terminais com contato aberto e acionamento
  DXF_BlocoIni 'UNI_CONTATOR' 0 0
    DXF_Circulo -3.0 0 0.9 '0' 256
    DXF_Circulo 3.0 0 0.9 '0' 256
    DXF_Linha -2.2 0.3 2.6 2.6 '0' 256
    DXF_Arco 0.2 1.45 1.4 200 340 '0' 256
  DXF_BlocoFim

  # Rele termico: retangulo com o simbolo de bimetal
  DXF_BlocoIni 'UNI_RELE' 0 0
    DXF_Poli @(@((-2.4),(-2.0)),@((2.4),(-2.0)),@((2.4),(2.0)),@((-2.4),(2.0))) '0' $true
    DXF_Linha -1.4 -1.2 -1.4 1.2 '0' 256
    DXF_Linha -1.4 1.2 1.4 1.2 '0' 256
    DXF_Linha 1.4 1.2 1.4 -1.2 '0' 256
  DXF_BlocoFim

  # Aterramento
  DXF_BlocoIni 'ATERRAMENTO' 0 0
    DXF_Linha 0 0 0 -1.6 '0' 256
    DXF_Linha -2.4 -1.6 2.4 -1.6 '0' 256
    DXF_Linha -1.5 -2.4 1.5 -2.4 '0' 256
    DXF_Linha -0.7 -3.2 0.7 -3.2 '0' 256
  DXF_BlocoFim

  # Transformador de medicao / medidor em unifilar
  DXF_BlocoIni 'UNI_MEDIDOR' 0 0
    DXF_Circulo 0 0 3.2 '0' 256
    DXF_Texto 0 -1.0 'kWh' 1.8 '0' 'C'
  DXF_BlocoFim

  # Marca de condutor no eletroduto -------------------------------------
  # Fase: traco simples | Neutro: traco com bandeira | Retorno: traco com seta
  # Protecao: traco com T. Desenhados na horizontal, rotacionados no uso.
  DXF_BlocoIni 'COND_FASE' 0 0
    DXF_Linha 0 -1.3 0 1.3 '0' 256
  DXF_BlocoFim
  DXF_BlocoIni 'COND_NEUTRO' 0 0
    DXF_Linha 0 -1.3 0 1.3 '0' 256
    DXF_Linha 0 1.3 1.1 1.3 '0' 256
  DXF_BlocoFim
  DXF_BlocoIni 'COND_RETORNO' 0 0
    DXF_Linha 0 -1.3 0 1.3 '0' 256
    DXF_Linha 0 1.3 0.8 0.6 '0' 256
  DXF_BlocoFim
  DXF_BlocoIni 'COND_TERRA' 0 0
    DXF_Linha 0 -1.3 0 1.3 '0' 256
    DXF_Linha -0.7 1.3 0.7 1.3 '0' 256
  DXF_BlocoFim
}
