# ============================================================================
# ROTINAS DE DESENHO DA PLANTA EM DXF (model space, milimetros reais)
# Escala de plotagem 1:50 -> os blocos de simbologia entram com escala 50.
# ============================================================================

$script:ESCPLOT = 40.0          # denominador da escala (1:50)

# Os blocos de simbologia foram desenhados para plotagem 1:50. A 1:40 o
# predio cresceu 25 % e os simbolos ficaram pequenos em relacao a ele; este
# fator os amplia no papel, junto com os recuos das anotacoes.
$script:FSIMB = 1.80
function MM([double]$metros) { $metros * 1000.0 }
function TXH([double]$mmPapel) { $mmPapel * $script:ESCPLOT }   # altura de texto no modelo

# --------------------------------------------------------------- PAREDES
# Parede em corte: contorno grosso + hachura inclinada
function ParedeCorte([double]$x1,[double]$y1,[double]$x2,[double]$y2) {
  $pts = @(@(($x1),($y1)), @(($x2),($y1)), @(($x2),($y2)), @(($x1),($y2)))
  DXF_Poli $pts 'ARQ-PAREDE' $true
  # espacamento em mm de PAPEL (0,80), nao em unidade de modelo: fixo em 40 a
  # hachura mudava de densidade junto com a escala de plotagem
  DXF_Hachura $pts 'ARQ-HACHURA' 'ANSI31' (0.80*$script:ESCPLOT) 0
}

# ------------------------------------------------------------------ PORTA
# Vao de porta com folha e arco de abertura de 90 graus.
# (px,py) = batente onde a folha gira; dir = 'H' ou 'V'; larg = largura do vao (mm)
# sentidoAbrir = +1 ou -1 (lado para onde a folha abre)
function Porta([double]$px,[double]$py,[string]$dir,[double]$larg,[int]$sx,[int]$sy) {
  if ($dir -eq 'H') {
    # folha perpendicular a parede horizontal
    DXF_Linha $px $py $px ($py + $sy*$larg) 'ARQ-ESQUADRIA' 256
    $a1 = if ($sy -gt 0) { 0.0 } else { 270.0 }
    $a2 = if ($sy -gt 0) { 90.0 } else { 360.0 }
    DXF_Arco $px $py $larg $a1 $a2 'ARQ-ESQUADRIA' 256 'TRACEJADA'
  } else {
    DXF_Linha $px $py ($px + $sx*$larg) $py 'ARQ-ESQUADRIA' 256
    $a1 = if ($sx -gt 0) { 270.0 } else { 90.0 }
    $a2 = if ($sx -gt 0) { 360.0 } else { 180.0 }
    DXF_Arco $px $py $larg $a1 $a2 'ARQ-ESQUADRIA' 256 'TRACEJADA'
  }
}

# ---------------------------------------------------------------- JANELA
function Janela([double]$x1,[double]$y1,[double]$x2,[double]$y2) {
  DXF_Linha $x1 $y1 $x2 $y2 'ARQ-ESQUADRIA' 256
  if ([math]::Abs($x2-$x1) -gt [math]::Abs($y2-$y1)) {
    $m = ($y1+$y2)/2.0
    DXF_Linha $x1 $m $x2 $m 'ARQ-ESQUADRIA' 256
  } else {
    $m = ($x1+$x2)/2.0
    DXF_Linha $m $y1 $m $y2 'ARQ-ESQUADRIA' 256
  }
}

# ============================================================ ELETRODUTO
# Trecho de eletroduto desenhado como ARCO (convencao brasileira).
# Devolve @(cx,cy,raio,angMedio) para quem quiser anotar sobre ele.
function TrechoEletroduto([double]$ax,[double]$ay,[double]$bx,[double]$by,[double]$curv=0.14,[string]$lay='ELE-ELETRODUTO') {
  $dx = $bx-$ax; $dy = $by-$ay
  $L  = [math]::Sqrt($dx*$dx + $dy*$dy)
  if ($L -lt 1) { return $null }
  if ([math]::Abs($curv) -le 0.001) {
    DXF_Linha $ax $ay $bx $by $lay 256
    return @((($ax+$bx)/2.0), (($ay+$by)/2.0), 0.0, ([math]::Atan2($dy,$dx)*180/[math]::PI))
  }
  # Flecha proporcional ao vao, mas limitada: sem o teto, um trecho de 10 m
  # viraria um arco de 1,2 m de flecha, que invade os ambientes vizinhos.
  # O SINAL de curv escolhe o lado do bojo pela normal — nunca pelo raio, que
  # em DXF precisa ser sempre positivo.
  $ladoNeg = ($curv -lt 0)
  # teto da flecha em mm de PAPEL (5,2), para o bojo nao engordar com a escala
  $s = [math]::Min(([math]::Abs($curv) * $L), (3.6*$script:ESCPLOT))
  if ($s -lt (0.15*$script:ESCPLOT)) { $s = 0.15*$script:ESCPLOT }
  if ($s -gt $L/2.2) { $s = $L/2.2 }    # mantem o arco menor que a semicircunferencia
  $R = (($L*$L)/4.0 + $s*$s) / (2.0*$s) # raio, sempre positivo
  $mx = ($ax+$bx)/2.0; $my = ($ay+$by)/2.0
  $ux = $dx/$L; $uy = $dy/$L
  $nx = -$uy;   $ny = $ux               # normal a esquerda
  if ($ladoNeg) { $nx = $uy; $ny = -$ux }
  $d  = $R - $s
  $cx = $mx - $nx*$d; $cy = $my - $ny*$d

  $a1 = [math]::Atan2(($ay-$cy),($ax-$cx)) * 180/[math]::PI
  $a2 = [math]::Atan2(($by-$cy),($bx-$cx)) * 180/[math]::PI
  if ($a1 -lt 0) { $a1 += 360 }
  if ($a2 -lt 0) { $a2 += 360 }
  $span = $a2 - $a1; if ($span -lt 0) { $span += 360 }
  if ($span -gt 180) { $t=$a1; $a1=$a2; $a2=$t }   # garante o arco menor
  DXF_Arco $cx $cy $R $a1 $a2 $lay 256

  # ponto medio do arco e tangente ali
  $am = $a1 + (($a2-$a1 + $(if($a2 -lt $a1){360}else{0})) / 2.0)
  $ar = $am * [math]::PI/180
  $pmx = $cx + $R*[math]::Cos($ar); $pmy = $cy + $R*[math]::Sin($ar)
  $tang = $am + 90.0
  return @($pmx, $pmy, $R, $tang)
}

# Marcas de condutor + numero do circuito sobre um ponto do eletroduto.
# tipos = @('F','N','PE',...) ; ang = direcao da linha no ponto (graus)
function MarcasCondutor([double]$px,[double]$py,[double]$ang,$tipos,[string]$circ) {
  $mapa = @{ 'F'='COND_FASE'; 'N'='COND_NEUTRO'; 'R'='COND_RETORNO'; 'PE'='COND_TERRA' }
  $passo = 1.5 * $script:ESCPLOT * $script:FSIMB   # entre marcas, no papel
  $ar = $ang * [math]::PI/180
  $ux = [math]::Cos($ar); $uy = [math]::Sin($ar)
  $n = $tipos.Count
  for ($i=0; $i -lt $n; $i++) {
    $off = ($i - ($n-1)/2.0) * $passo
    $mx = $px + $ux*$off; $my = $py + $uy*$off
    DXF_Insere $mapa[$tipos[$i]] $mx $my ($script:ESCPLOT*$script:FSIMB) $ang 'ELE-ELETRODUTO'
  }
  if ($circ) {
    $perpx = -$uy; $perpy = $ux
    $d = 2.6 * $script:ESCPLOT * $script:FSIMB
    $tx = $px + $perpx*$d; $ty = $py + $perpy*$d
    AC_Texto $tx $ty ("-" + $circ + "-") (TXH 2.9) 'ELE-TEXTO' 'C' | Out-Null
  }
}

# ================================================================ SIMBOLOS
# Os textos passam pela anticolisao (AC_Texto) e cada simbolo reserva a sua area.

# Ponto de luz: potencia em cima, numero do CIRCUITO embaixo a esquerda e letra
# de comando embaixo a direita — era o que faltava para identificar o ramal
# olhando so para o simbolo.
function PontoLuz([double]$px,[double]$py,[string]$bloco,[string]$pot,[string]$circ,[string]$cmd) {
  $e = $script:ESCPLOT * $script:FSIMB
  DXF_Insere $bloco $px $py $e 0 'ELE-PONTO-LUZ'
  if ($bloco -eq 'LUZ_TUBULAR') {
    # luminaria de embutir: o retangulo e baixo demais, a anotacao vai fora
    AC_Reserva $px $py (3.0*$e)
    AC_Texto $px ($py + 2.4*$e) $pot (TXH 2.9) 'ELE-TEXTO' 'C' (TXH 3.4) $true | Out-Null
    AC_Texto $px ($py - 3.6*$e) ("$circ  $cmd") (TXH 2.9) 'ELE-TEXTO' 'C' (TXH 3.6) $true | Out-Null
  } else {
    # circulo: potencia acima do diametro, circuito e comando abaixo dele
    AC_Reserva $px $py (4.0*$e)
    DXF_Texto $px ($py + 0.9*$e) $pot (TXH 2.7) 'ELE-TEXTO' 'C'
    DXF_Texto ($px - 1.45*$e) ($py - 2.1*$e) $circ (TXH 2.5) 'ELE-TEXTO' 'C'
    DXF_Texto ($px + 1.45*$e) ($py - 2.1*$e) $cmd (TXH 2.5) 'ELE-TEXTO' 'C'
  }
}

# O apice do triangulo chega a 4,6 mm do ponto de insercao. As duas linhas de
# anotacao ficam ALEM dele e com 2,8 mm entre si: com 2,0 mm as caixas das duas
# se tocavam, a anticolisao empurrava a potencia para baixo e ela caia sobre o
# simbolo.
function Tomada([double]$px,[double]$py,[string]$bloco,[double]$rot,[string]$circ,[string]$pot) {
  $e = $script:ESCPLOT * $script:FSIMB
  DXF_Insere $bloco $px $py $e $rot 'ELE-TOMADA'
  AC_Reserva $px $py (3.0*$e)
  $ar = ($rot+90) * [math]::PI/180
  $tx = $px + [math]::Cos($ar)*8.6*$e
  $ty = $py + [math]::Sin($ar)*8.6*$e
  $p1 = AC_Texto $tx ($ty + 1.0*$e) ("-" + $circ + "-") (TXH 2.9) 'ELE-TEXTO' 'C' (TXH 3.6) $true
  AC_Texto $p1[0] ($p1[1] - 2.8*$e) $pot (TXH 2.6) 'ELE-TEXTO' 'C' (TXH 3.3) $true | Out-Null
}

function Comando([double]$px,[double]$py,[string]$bloco,[string]$letra) {
  $e = $script:ESCPLOT * $script:FSIMB
  DXF_Insere $bloco $px $py $e 0 'ELE-COMANDO'
  AC_Reserva $px $py (2.2*$e)
  # so vertical: deslocada na horizontal, a letra se solta do interruptor
  AC_Texto ($px + 2.8*$e) ($py - 0.8*$e) $letra (TXH 2.9) 'ELE-TEXTO' 'L' (TXH 3.5) $true | Out-Null
}
# ------------------------------------------------------------------ COTAS
function Cota([double]$x1,[double]$y1,[double]$x2,[double]$y2,[double]$desl,[string]$txt) {
  $e = $script:ESCPLOT * $script:FSIMB
  $dx=$x2-$x1; $dy=$y2-$y1
  $L=[math]::Sqrt($dx*$dx+$dy*$dy); if($L -lt 1){return}
  $ux=$dx/$L; $uy=$dy/$L; $nx=-$uy; $ny=$ux
  $ax=$x1+$nx*$desl; $ay=$y1+$ny*$desl
  $bx=$x2+$nx*$desl; $by=$y2+$ny*$desl
  DXF_Linha $ax $ay $bx $by 'COTAS' 256
  DXF_Linha $x1 $y1 ($ax+$nx*1.5*$e) ($ay+$ny*1.5*$e) 'COTAS' 256
  DXF_Linha $x2 $y2 ($bx+$nx*1.5*$e) ($by+$ny*1.5*$e) 'COTAS' 256
  # ticks a 45 graus
  $t=1.2*$e
  DXF_Linha ($ax-$ux*$t-$nx*$t) ($ay-$uy*$t-$ny*$t) ($ax+$ux*$t+$nx*$t) ($ay+$uy*$t+$ny*$t) 'COTAS' 256
  DXF_Linha ($bx-$ux*$t-$nx*$t) ($by-$uy*$t-$ny*$t) ($bx+$ux*$t+$nx*$t) ($by+$uy*$t+$ny*$t) 'COTAS' 256
  $mx=($ax+$bx)/2.0; $my=($ay+$by)/2.0
  $rot=[math]::Atan2($dy,$dx)*180/[math]::PI
  if ($rot -gt 90 -or $rot -le -90) { $rot += 180 }
  DXF_Texto ($mx+$nx*0.9*$e) ($my+$ny*0.9*$e) $txt (TXH 2.5) 'COTAS' 'C' $rot
}

# ---------------------------------------------------------- ESCALA GRAFICA
function EscalaGrafica([double]$px,[double]$py,[int]$metros=5) {
  $e = $script:ESCPLOT * $script:FSIMB
  $alt = 1.6*$e
  for ($i=0; $i -lt $metros; $i++) {
    $x0 = $px + $i*1000.0
    $pts = @(@(($x0),($py)), @((($x0+1000.0)),($py)), @((($x0+1000.0)),(($py+$alt))), @(($x0),(($py+$alt))))
    DXF_Poli $pts 'COTAS' $true
    if ($i % 2 -eq 0) { DXF_Solido $x0 $py ($x0+1000.0) $py $x0 ($py+$alt) ($x0+1000.0) ($py+$alt) 'COTAS' 256 }
    DXF_Texto $x0 ($py - 1.4*$e) ([string]$i) (TXH 2.0) 'COTAS' 'C'
  }
  DXF_Texto ($px + $metros*1000.0) ($py - 1.4*$e) ([string]$metros + ' m') (TXH 2.0) 'COTAS' 'C'
  DXF_Texto ($px + $metros*500.0) ($py + $alt + 0.8*$e) ("ESCALA 1:" + [int]$script:ESCPLOT) (TXH 2.2) 'COTAS' 'C'
}
