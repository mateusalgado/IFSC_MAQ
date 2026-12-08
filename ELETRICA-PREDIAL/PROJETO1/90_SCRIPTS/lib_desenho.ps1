# Simbologia NBR-5444 / Mussoi, desenhada sobre o canvas multi-backend.
# Coordenadas de entrada em METROS (planta); saida em MILIMETROS de papel.

$script:PX0 = 65.0     # x do canto sup-esq da planta (mm de papel)
$script:PY0 = 25.0     # y do canto sup-esq da planta (mm de papel)
$script:ESC = 20.0     # mm por metro -> escala 1:50

function SetOrigemPlanta($x0,$y0,$esc=20.0) { $script:PX0=$x0; $script:PY0=$y0; $script:ESC=$esc }
function MX([double]$m) { [math]::Round($script:PX0 + $m*$script:ESC, 3) }
function MY([double]$m) { [math]::Round($script:PY0 + $m*$script:ESC, 3) }
function ML([double]$m) { [math]::Round($m*$script:ESC, 3) }

# ---------------------------------------------------------------- ILUMINACAO
# Ponto de luz no teto: circulo. Highbay: circulo com X. Painel: retangulo com eixo.
function SimLuz($xm,$ym,$circ,$va,$cmd,$tipo,$cor='#000000') {
  $x = MX $xm; $y = MY $ym
  switch ($tipo) {
    'highbay' {
      $r = 2.2
      C_Circle $x $y $r '#ffffff' '#000000' 0.35
      $d = $r*0.68
      C_Line ($x-$d) ($y-$d) ($x+$d) ($y+$d) '#000000' 0.25
      C_Line ($x-$d) ($y+$d) ($x+$d) ($y-$d) '#000000' 0.25
    }
    'painel' {
      C_Rect ($x-3.2) ($y-1.2) 6.4 2.4 '#ffffff' '#000000' 0.3
      C_Line ($x-3.2) $y ($x+3.2) $y '#000000' 0.2
    }
    default {
      $r = 1.9
      C_Circle $x $y $r '#ffffff' '#000000' 0.35
      C_Line ($x-$r) $y ($x+$r) $y '#000000' 0.25
    }
  }
  C_Text ($x+3.4) ($y-0.4) "$circ" 1.55 'start' $cor $true
  C_Text ($x+3.4) ($y+1.3) "${va}W $cmd" 1.2 'start' '#555555'
}

# ------------------------------------------------------------------- TOMADAS
# Semicirculo cheio. Altura codificada por cor de preenchimento.
function SimTomada($xm,$ym,$circ,$va,$h,$cor='#000000') {
  $x = MX $xm; $y = MY $ym
  $r = 2.0
  $fill = if ($h -ge 2.0) { '#1a7a1a' } elseif ($h -ge 1.0) { '#1a4a9a' } else { '#222222' }
  C_Arc $x $y $r 180 360 $fill '#000000' 0.25 $true
  C_Line ($x-$r) $y ($x+$r) $y '#000000' 0.3
  C_Text ($x+2.4) ($y-0.4) "$circ" 1.45 'start' $cor $true
  C_Text ($x+2.4) ($y+1.2) "$va" 1.15 'start' '#666666'
}

# TUE: semicirculo maior, hachurado, com traco vertical
function SimTUE($xm,$ym,$circ,$w,$cor='#000000') {
  $x = MX $xm; $y = MY $ym
  $r = 2.5
  C_Arc $x $y $r 180 360 '#cc6600' '#000000' 0.35 $true
  C_Line ($x-$r) $y ($x+$r) $y '#000000' 0.35
  C_Line $x $y $x ($y-$r*0.8) '#ffffff' 0.4
  C_Text ($x+3.0) ($y-0.4) "$circ" 1.55 'start' $cor $true
  C_Text ($x+3.0) ($y+1.3) "$w W" 1.2 'start' '#555555'
}

# -------------------------------------------------------------- INTERRUPTOR
function SimInterruptor($xm,$ym,$cmd,$tipo) {
  $x = MX $xm; $y = MY $ym
  if ($tipo -eq 'sensor') {
    C_Circle $x $y 1.6 '#ffffff' '#000000' 0.35
    C_Text $x ($y+0.8) 'S' 2.2 'middle' '#000000' $true
    C_Arc $x $y 2.8 -55 55 $null '#000000' 0.25 $false
    C_Arc $x $y 3.8 -45 45 $null '#000000' 0.2 $false
    C_Text ($x+4.6) ($y+0.6) "$cmd" 1.5 'start' '#000000' $true
    return
  }
  $r = 1.0
  C_Circle $x $y $r '#ffffff' '#000000' 0.3
  $n = switch ($tipo) { '2secoes' {2} '3secoes' {3} default {1} }
  for ($i=0; $i -lt $n; $i++) {
    $off = ($i - ($n-1)/2.0) * 1.0
    C_Line ($x+$off*0.5) ($y-$r) ($x+$off*1.4) ($y-$r-1.8) '#000000' 0.3
  }
  if ($tipo -eq 'paralelo') { C_Text ($x-1.4) ($y-2.4) 'PAR' 1.3 'middle' '#0050c8' $true }
  C_Text ($x+1.6) ($y+2.2) "$cmd" 1.7 'start' '#000000' $true
}

# ------------------------------------------------------------------- QUADROS
function SimQuadro($xm,$ym,$larg,$alt,$sigla,$tipo) {
  $x = MX ($xm - $larg/2); $y = MY ($ym - $alt/2)
  $w = ML $larg; $h = ML $alt
  $fill = switch ($tipo) { 'medicao' {'#ffd9e6'} 'geral' {'#d9d9d9'} 'ccm' {'#ccf0cc'} default {'#e8e8e8'} }
  C_Rect $x $y $w $h $fill '#000000' 0.6
  for ($i=1.2; $i -lt ($w+$h); $i+=1.6) {
    $ax = $x + [math]::Max(0,$i-$h); $ay = $y + $h - [math]::Min($i,$h)
    $bx = $x + [math]::Min($i,$w);   $by = $y + $h - [math]::Max(0,$i-$w)
    C_Line $ax $ay $bx $by '#666666' 0.15
  }
  C_Rect $x $y $w $h $null '#000000' 0.6
  C_Text ($x+$w/2) ($y-1.0) $sigla 2.4 'middle' '#000000' $true
}

# -------------------------------------------------------------------- MOTOR
function SimMotor($xm,$ym,$circ,$rot,$cor='#008040') {
  $x = MX $xm; $y = MY $ym
  C_Circle $x $y 2.8 '#ffffff' '#000000' 0.45
  C_Text $x ($y+1.0) 'M' 3.0 'middle' '#000000' $true
  C_Text $x ($y+5.6) "$circ" 1.8 'middle' $cor $true
  C_Text $x ($y+7.6) "$rot" 1.5 'middle' '#333333'
}

# --------------------------------------------------------------- ELETRODUTO
# Linha do circuito + marcas transversais = numero de condutores.
function Eletroduto($x1,$y1,$x2,$y2,$nfios,$cor='#000000',$noPiso=$false) {
  $dash = if ($noPiso) { '2 1' } else { $null }
  C_Line $x1 $y1 $x2 $y2 $cor 0.4 $dash
  $dx = $x2-$x1; $dy = $y2-$y1
  $len = [math]::Sqrt($dx*$dx+$dy*$dy)
  if ($len -lt 7) { return }
  $ux = $dx/$len; $uy = $dy/$len
  $px = -$uy; $py = $ux
  $mx = ($x1+$x2)/2; $my = ($y1+$y2)/2
  for ($i=0; $i -lt $nfios; $i++) {
    $off = ($i - ($nfios-1)/2.0) * 1.0
    $cx = $mx + $ux*$off; $cy = $my + $uy*$off
    C_Line ($cx-$px*1.2-$ux*0.6) ($cy-$py*1.2-$uy*0.6) ($cx+$px*1.2+$ux*0.6) ($cy+$py*1.2+$uy*0.6) $cor 0.3
  }
}
