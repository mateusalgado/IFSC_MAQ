# Folha de conferencia da biblioteca de blocos NBR-5444.
$ErrorActionPreference='Stop'
$raiz = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
. "$raiz\90_SCRIPTS\dxf_r2000.ps1"
. "$raiz\90_SCRIPTS\blocos_nbr5444.ps1"

DXF_Novo
DXF_Camada 'MOLDURA'   7 70
DXF_Camada 'SIMBOLO'   7 35
DXF_Camada 'TEXTO'     7 18
DXF_Camada 'GRADE'     8 18
DefinirBlocosNBR

$itens = @(
  @('LUZ_TETO',     'Ponto de luz no teto',            'luz'),
  @('LUZ_PAREDE',   'Ponto de luz na parede (arandela)','luz'),
  @('LUZ_TUBULAR',  'Luminaria fluorescente / LED',    'luz'),
  @('LUZ_HIGHBAY',  'Luminaria de galpao (highbay)',   'luz'),
  @('TOM_BAIXA',    'Tomada baixa   h = 0,30 m',       'tom'),
  @('TOM_MEDIA',    'Tomada media   h = 1,30 m',       'tom'),
  @('TOM_ALTA',     'Tomada alta    h = 2,25 m',       'tom'),
  @('TOM_PISO',     'Tomada no piso',                  'tom'),
  @('TOM_TUE',      'Tomada de uso especifico (TUE)',  'tom'),
  @('INT_SIMPLES',  'Interruptor simples',             'int'),
  @('INT_DUPLO',    'Interruptor de 2 secoes',         'int'),
  @('INT_TRIPLO',   'Interruptor de 3 secoes',         'int'),
  @('INT_PARALELO', 'Interruptor paralelo (three-way)','int'),
  @('SENSOR_PRES',  'Sensor de presenca',              'int'),
  @('FOTOCELULA',   'Fotocelula',                      'int'),
  @('QUADRO_TERM',  'Quadro terminal (QDT / CCM)',     'qd'),
  @('QUADRO_DIST',  'Quadro de distribuicao (QGBT)',   'qd'),
  @('QUADRO_MED',   'Quadro de medicao (QM)',          'qd'),
  @('MOTOR',        'Motor eletrico trifasico',        'mot'),
  @('AQUECEDOR',    'Aquecedor resistivo',             'mot'),
  @('UNI_DISJ',     'Disjuntor termomagnetico',        'uni'),
  @('UNI_DR',       'Dispositivo diferencial-residual','uni'),
  @('UNI_DPS',      'Protecao contra surtos (DPS)',    'uni'),
  @('UNI_CONTATOR', 'Contator',                        'uni'),
  @('UNI_RELE',     'Rele termico de sobrecarga',      'uni'),
  @('UNI_MEDIDOR',  'Medidor de energia',              'uni'),
  @('ATERRAMENTO',  'Aterramento',                     'uni'),
  @('COND_FASE',    'Condutor fase',                   'cond'),
  @('COND_NEUTRO',  'Condutor neutro',                 'cond'),
  @('COND_RETORNO', 'Condutor retorno',                'cond'),
  @('COND_TERRA',   'Condutor de protecao (PE)',       'cond')
)

# folha A3 deitada para conferencia
$W=420.0; $H=297.0
DXF_Poli @(@(0,0),@(($W),0),@(($W),($H)),@(0,($H))) 'MOLDURA' $true
DXF_Texto ($W/2) ($H-16) 'SIMBOLOGIA - NBR-5444 / MUSSOI' 6.0 'TEXTO' 'C'
DXF_Texto ($W/2) ($H-24) 'geometria em milimetros de papel - inserida com escala 50 na planta 1:50' 2.6 'TEXTO' 'C'

$col=0; $lin=0; $porCol=11
$x0=24.0; $y0=$H-40.0; $dx=132.0; $dy=17.5
foreach ($it in $itens) {
  $cx = $x0 + $col*$dx
  $cy = $y0 - $lin*$dy
  DXF_Linha ($cx-14) ($cy-8.5) ($cx+112) ($cy-8.5) 'GRADE' 256
  DXF_Insere $it[0] $cx $cy 1.0 0 'SIMBOLO'
  DXF_Texto ($cx+16) ($cy-1.4) $it[1] 2.6 'TEXTO' 'L'
  DXF_Texto ($cx+16) ($cy-5.2) $it[0] 1.8 'GRADE' 'L'
  $lin++
  if ($lin -ge $porCol) { $lin=0; $col++ }
}

# demonstracao de orientacao das tomadas
$bx=24.0; $by=52.0
DXF_Texto $bx ($by+22) 'ORIENTACAO DAS TOMADAS - o apice fica sobre a parede e o simbolo abre para dentro do ambiente' 2.6 'TEXTO' 'L'
$casos=@(@(0,'parede embaixo'),@(90,'parede a esquerda'),@(180,'parede em cima'),@(270,'parede a direita'))
$i=0
foreach ($c in $casos) {
  $px = $bx + 10 + $i*62
  DXF_Linha ($px-16) $by ($px+16) $by 'GRADE' 256
  $rotC = [double]$c[0]
  DXF_Insere 'TOM_BAIXA' $px $by 1.0 $rotC 'SIMBOLO'
  DXF_Texto $px ($by-7) ("rot " + $rotC + " graus") 2.0 'TEXTO' 'C'
  DXF_Texto $px ($by-11) $c[1] 1.8 'GRADE' 'C'
  $i++
}

# demonstracao de marcas de condutor sobre eletroduto
$ex=252.0; $ey=52.0
DXF_Texto $ex ($ey+22) 'MARCAS DE CONDUTOR SOBRE O ELETRODUTO' 2.6 'TEXTO' 'L'
DXF_Arco ($ex+55) ($ey-26) 48 58 122 'SIMBOLO' 256
$marcas=@('COND_FASE','COND_NEUTRO','COND_RETORNO','COND_TERRA')
$i=0
foreach ($m in $marcas) {
  $px=$ex+22+$i*18
  DXF_Insere $m $px ($ey+4) 1.0 0 'SIMBOLO'
  $i++
}
DXF_Texto ($ex+22) ($ey-4) 'F' 2.0 'TEXTO' 'C'
DXF_Texto ($ex+40) ($ey-4) 'N' 2.0 'TEXTO' 'C'
DXF_Texto ($ex+58) ($ey-4) 'R' 2.0 'TEXTO' 'C'
DXF_Texto ($ex+76) ($ey-4) 'PE' 2.0 'TEXTO' 'C'
DXF_Texto ($ex+22) ($ey-9) 'fase' 1.8 'GRADE' 'C'
DXF_Texto ($ex+40) ($ey-9) 'neutro' 1.8 'GRADE' 'C'
DXF_Texto ($ex+58) ($ey-9) 'retorno' 1.8 'GRADE' 'C'
DXF_Texto ($ex+76) ($ey-9) 'protecao' 1.8 'GRADE' 'C'

# exemplo de anotacao completa de um ponto de luz
$lx=252.0; $ly=14.0
DXF_Texto $lx ($ly+16) 'ANOTACAO DO PONTO DE LUZ (padrao da referencia)' 2.6 'TEXTO' 'L'
DXF_Insere 'LUZ_TETO' ($lx+14) ($ly+4) 1.6 0 'SIMBOLO'
DXF_Texto ($lx+14) ($ly+5.6) '170' 2.0 'TEXTO' 'C'
DXF_Texto ($lx+11.4) ($ly+0.6) '1' 2.0 'TEXTO' 'C'
DXF_Texto ($lx+16.8) ($ly+0.6) 'd' 2.0 'TEXTO' 'C'
DXF_Texto ($lx+26) ($ly+6) 'potencia prevista (VA)' 2.0 'GRADE' 'L'
DXF_Texto ($lx+26) ($ly+2) 'qtd. de lampadas | letra do comando' 2.0 'GRADE' 'L'

$n = DXF_Salvar "$raiz\03_DESENHO\SIMBOLOGIA.dxf"
"blocos definidos: $($itens.Count) | entidades no modelo: $n"
