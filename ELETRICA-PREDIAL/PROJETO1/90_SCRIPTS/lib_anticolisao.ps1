# ============================================================================
# ANTICOLISAO DE ROTULOS
# Guarda a caixa envolvente de cada texto ja colocado e, quando um novo rotulo
# cairia por cima de outro, desloca-o para a posicao livre mais proxima.
# Coordenadas em unidades do MODELO (milimetros reais).
# ============================================================================

$script:caixas = New-Object System.Collections.ArrayList

function AC_Limpar { $script:caixas = New-Object System.Collections.ArrayList }

function AC_Larg([string]$s,[double]$h) { return ([double]$s.Length) * $h * 0.58 }

function AC_Colide([double]$x,[double]$y,[double]$w,[double]$h) {
  $x1=$x; $x2=$x+$w; $y1=$y; $y2=$y+$h
  foreach ($c in $script:caixas) {
    if ($x1 -lt $c.x2 -and $x2 -gt $c.x1 -and $y1 -lt $c.y2 -and $y2 -gt $c.y1) { return $true }
  }
  return $false
}

function AC_Registra([double]$x,[double]$y,[double]$w,[double]$h) {
  [void]$script:caixas.Add(@{x1=$x; y1=$y; x2=$x+$w; y2=$y+$h})
}

# Reserva a area de um simbolo para que nenhum texto caia sobre ele
function AC_Reserva([double]$cx,[double]$cy,[double]$raio) {
  AC_Registra ($cx-$raio) ($cy-$raio) ($raio*2) ($raio*2)
}

# Coloca um texto desviando de colisoes. just: 'L' | 'C' | 'R'
# Devolve @(x,y) usado.
function AC_Texto([double]$x,[double]$y,[string]$s,[double]$h,[string]$lay,[string]$just='L',[double]$passo=0,[bool]$soVertical=$false) {
  if (-not $s) { return @($x,$y) }
  if ($passo -le 0) { $passo = $h * 1.15 }
  $w = AC_Larg $s $h
  # cada elemento entre parenteses: em PowerShell a virgula tem precedencia
  # MAIOR que a multiplicacao, entao @($w*0.6, 0) seria lido como $w*(0.6,0)
  $dx1 = $w*0.6; $dx2 = $w*1.1
  # Anotacao de ponto (tomada, luminaria) so pode subir ou descer: deslocada na
  # horizontal, ela se solta do simbolo e deixa de ser possivel saber a que
  # ponto pertence.
  if ($soVertical) {
    $candidatos = @(
      @(0.0, 0.0), @(0.0, ($passo)), @(0.0, (-$passo)),
      @(0.0, (2*$passo)), @(0.0, (-2*$passo)),
      @(0.0, (3*$passo)), @(0.0, (-3*$passo)),
      @(0.0, (4*$passo)), @(0.0, (-4*$passo))
    )
  } else {
    $candidatos = @(
      @(0.0, 0.0), @(0.0, ($passo)), @(0.0, (-$passo)), @(0.0, (2*$passo)), @(0.0, (-2*$passo)),
      @(($dx1), 0.0), @((-$dx1), 0.0),
      @(($dx1), ($passo)), @((-$dx1), ($passo)),
      @(($dx1), (-$passo)), @((-$dx1), (-$passo)),
      @(0.0, (3*$passo)), @(0.0, (-3*$passo)),
      @(($dx2), 0.0), @((-$dx2), 0.0)
    )
  }
  foreach ($d in $candidatos) {
    $tx = $x + [double]$d[0]; $ty = $y + [double]$d[1]
    $bx = switch ($just) { 'C' { $tx - $w/2 } 'R' { $tx - $w } default { $tx } }
    if (-not (AC_Colide $bx ($ty-$h*0.25) $w ($h*1.15))) {
      AC_Registra $bx ($ty-$h*0.25) $w ($h*1.15)
      DXF_Texto $tx $ty $s $h $lay $just
      return @($tx,$ty)
    }
  }
  # nenhuma posicao livre: usa a original mesmo, para nao perder informacao
  $bx = switch ($just) { 'C' { $x - $w/2 } 'R' { $x - $w } default { $x } }
  AC_Registra $bx ($y-$h*0.25) $w ($h*1.15)
  DXF_Texto $x $y $s $h $lay $just
  return @($x,$y)
}
