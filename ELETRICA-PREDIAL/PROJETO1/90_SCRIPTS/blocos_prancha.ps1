# Blocos B1 (quadro de cargas), B2 (unifilar dos quadros), A3 (unifilar da entrada),
# A2 (legenda), B3 (rotulo) e a moldura da folha A2.

# ---------------------------------------------------------------- utilidades
function Moldura([double]$W,[double]$H) {
  C_Layer 'MOLDURA'
  C_Rect 25 7 ($W-32) ($H-14) $null '#000000' 0.7
  C_Rect 27 9 ($W-36) ($H-18) $null '#000000' 0.25
}
function TituloBloco([double]$x,[double]$y,[double]$w,[string]$t) {
  C_Rect $x $y $w 6.5 '#e8e8e8' '#000000' 0.4
  C_Text ($x+2) ($y+4.6) $t 3.0 'start' '#000000' $true
}
function Cx([double]$x,[double]$y,[double]$w,[double]$h,[string]$fill=$null) {
  C_Rect $x $y $w $h $fill '#000000' 0.35
}

# ================================================================ B1 — QUADRO DE CARGAS
function BlocoQuadroCargas([string]$raiz,[double]$X,[double]$Y,[double]$W,[double]$H) {
  $J = Get-Content "$raiz\02_DIMENSIONAMENTO\circuitos.json" -Raw -Encoding UTF8 | ConvertFrom-Json
  $dados = & "$raiz\90_SCRIPTS\calc_circuitos.ps1" $raiz

  C_Layer 'TABELA'
  TituloBloco $X $Y $W 'QUADRO DOS CIRCUITOS TERMINAIS'
  $y = $Y + 6.5

  # colunas (larguras em mm)
  $cols = @(
    @{n='CIRC.';   w=12; a='middle'},
    @{n='DESCRIÇÃO DO CIRCUITO'; w=54; a='start'},
    @{n='PTS';     w=8;  a='middle'},
    @{n='S (VA)';  w=14; a='end'},
    @{n='I_B (A)'; w=13; a='end'},
    @{n='FASE';    w=10; a='middle'},
    @{n='COND. (mm²)'; w=24; a='middle'},
    @{n='ELETR.'; w=13; a='middle'},
    @{n='DISJ.';   w=14; a='middle'},
    @{n='C';       w=6;  a='middle'}
  )
  $totW = 0; foreach ($c in $cols) { $totW += $c.w }
  $esc = ($W-1) / $totW
  foreach ($c in $cols) { $c.w = $c.w * $esc }

  $hCab = 7.0
  $nLin = $dados.Count + 5
  $hLin = [math]::Min(6.2, ($H - 6.5 - $hCab - 1) / $nLin)

  # cabecalho
  $cx = $X + 0.5
  C_Rect ($X+0.5) $y ($W-1) $hCab '#d0d8e8' '#000000' 0.35
  foreach ($c in $cols) {
    $tx = switch ($c.a) { 'middle' { $cx + $c.w/2 } 'end' { $cx + $c.w - 1 } default { $cx + 1 } }
    C_Text $tx ($y+4.6) $c.n 1.9 $c.a '#000000' $true
    C_Line ($cx+$c.w) $y ($cx+$c.w) ($y+$hCab) '#000000' 0.25
    $cx += $c.w
  }
  $y += $hCab

  $corQ = @{ 'QDT-E'='#e6eeff'; 'QDT-P'='#fff0e6'; 'CCM'='#e9f7e9' }
  $qAnt = $null
  foreach ($d in $dados) {
    if ($d.Quadro -ne $qAnt) {
      C_Rect ($X+0.5) $y ($W-1) $hLin '#cfcfcf' '#000000' 0.3
      C_Text ($X+2) ($y+$hLin-1.6) "QUADRO $($d.Quadro)" 2.1 'start' '#000000' $true
      $y += $hLin; $qAnt = $d.Quadro
    }
    C_Rect ($X+0.5) $y ($W-1) $hLin $corQ[$d.Quadro] '#000000' 0.2
    $vals = @($d.ID, $d.Desc, "$($d.Pts)", "$($d.VA)", ("{0:0.00}" -f $d.IB), $d.Fase,
              "$($d.Sadot)+$($d.Sadot)+$($d.PE)", "$($d.Eletroduto)", "$($d.In) A", $d.Curva)
    $cx = $X + 0.5
    for ($i=0; $i -lt $cols.Count; $i++) {
      $c = $cols[$i]
      $tx = switch ($c.a) { 'middle' { $cx + $c.w/2 } 'end' { $cx + $c.w - 1 } default { $cx + 1 } }
      $tam = if ($i -eq 1) { 1.75 } else { 1.8 }
      $bold = ($i -eq 0 -or $i -eq 8)
      C_Text $tx ($y+$hLin-1.5) $vals[$i] $tam $c.a '#000000' $bold
      C_Line ($cx+$c.w) $y ($cx+$c.w) ($y+$hLin) '#000000' 0.2
      $cx += $c.w
    }
    $y += $hLin
  }

  # rodape de totalizacao
  $tot = ($dados | Measure-Object -Property VA -Sum).Sum
  C_Rect ($X+0.5) $y ($W-1) ($hLin*1.2) '#c8d4e8' '#000000' 0.4
  C_Text ($X+2) ($y+$hLin-1.2) "CARGA INSTALADA TOTAL = $tot VA  |  30 193 W  |  DEMANDA = 25 169 W (25,17 kW)" 2.0 'start' '#000000' $true
  $y += $hLin*1.2
  C_Rect ($X+0.5) $y ($W-1) ($hLin*1.2) '#c8d4e8' '#000000' 0.4
  C_Text ($X+2) ($y+$hLin-1.2) "I_D = 40,14 A   |   I_dim = 50,18 A   |   PADRAO CELESC C2: 63 A / 16 mm2" 2.0 'start' '#000000' $true
  $y += $hLin*1.2
  C_Text ($X+2) ($y+3.2) "Cond.: cobre/PVC 70 C, metodo B1. f_t=1,00 (escrit. 30 C) / 0,87 (prod. 40 C); f_a=0,70 (3 circ./eletroduto)." 1.7 'start' '#444444'
  C_Text ($X+2) ($y+6.0) "Coluna COND.: fase + neutro + protecao (mm2). Circuitos de motor: 3F+PE." 1.7 'start' '#444444'
}

# ================================================================ B2 — UNIFILAR DOS QUADROS
function BlocoUnifilarQuadros([string]$raiz,[double]$X,[double]$Y,[double]$W,[double]$H) {
  $dados = & "$raiz\90_SCRIPTS\calc_circuitos.ps1" $raiz
  C_Layer 'UNIFILAR'
  TituloBloco $X $Y $W 'DIAGRAMA UNIFILAR DOS QUADROS TERMINAIS E DO CCM'
  $y0 = $Y + 9

  $quadros = @(
    @{id='QDT-E'; cor='#0050c8'; ger='32 A'; obs=@('DDR 4P 40A 30mA tipo A','DPS classe II 275V 20kA'); res=4},
    @{id='QDT-P'; cor='#c85000'; ger='20 A'; obs=@('IP54'); res=2},
    @{id='CCM';   cor='#008040'; ger='20 A'; obs=@('IP54','contator + rele termico'); res=3}
  )
  $larg = ($W - 4) / 3
  $ix = $X + 1
  foreach ($q in $quadros) {
    $g = @($dados | Where-Object { $_.Quadro -eq $q.id })
    $bx = $ix + 10          # x do barramento
    $ty = $y0

    # caixa do quadro
    C_Text ($ix + $larg/2) $ty $q.id 2.8 'middle' $q.cor $true
    $ty += 3

    # alimentacao + disjuntor geral
    C_Line $bx ($ty) $bx ($ty+5) '#000000' 0.5
    SimDisj $bx ($ty+5) $q.ger $true
    $ty += 11
    foreach ($o in $q.obs) { C_Text ($bx+3) ($ty) $o 1.5 'start' '#666666'; $ty += 2.4 }
    $ty += 1

    # barramento vertical
    $topoBar = $ty
    $passo = [math]::Min(5.2, ($H - ($ty-$Y) - 10) / ($g.Count + $q.res))
    foreach ($d in $g) {
      C_Line $bx $ty ($bx+5) $ty '#000000' 0.3
      SimDisjPeq ($bx+5) $ty "$($d.In)"
      C_Text ($bx+11) ($ty+0.7) "$($d.ID)" 1.8 'start' $q.cor $true
      C_Text ($bx+17) ($ty+0.7) "$($d.Sadot) mm2" 1.5 'start' '#444444'
      $ty += $passo
    }
    for ($r=1; $r -le $q.res; $r++) {
      C_Line $bx $ty ($bx+5) $ty '#999999' 0.3
      C_Text ($bx+6) ($ty+0.7) "RESERVA" 1.5 'start' '#999999'
      $ty += $passo
    }
    C_Line $bx $topoBar $bx $ty '#000000' 0.8
    $ix += $larg
  }
}

function SimDisj([double]$x,[double]$y,[string]$rot,[bool]$tri) {
  # disjuntor: retangulo com traco inclinado
  C_Rect ($x-2) $y 4 5 '#ffffff' '#000000' 0.4
  C_Line ($x-1.4) ($y+4.2) ($x+1.4) ($y+0.8) '#000000' 0.4
  if ($tri) { C_Text ($x+3) ($y+2) '3F+N' 1.4 'start' '#666666' }
  C_Text ($x+3) ($y+4.6) $rot 1.9 'start' '#000000' $true
}
function SimDisjPeq([double]$x,[double]$y,[string]$rot) {
  C_Rect $x ($y-1.4) 3 2.8 '#ffffff' '#000000' 0.3
  C_Line ($x+0.4) ($y+1.0) ($x+2.6) ($y-1.0) '#000000' 0.3
  C_Text ($x+3.6) ($y+0.7) "${rot}A" 1.5 'start' '#000000'
}

# ================================================================ A3 — UNIFILAR DA ENTRADA
function BlocoUnifilarEntrada([double]$ex,[double]$ey,[double]$W,[double]$H) {
  C_Layer 'UNIFILAR'
  TituloBloco $ex $ey $W 'DIAGRAMA UNIFILAR DA ENTRADA DE ENERGIA  (REDE - QM - QGBT)'
  $ey = $ey + 14
  $ex = $ex + 12

  # rede da concessionaria
  C_Text $ex ($ey-4) 'REDE CELESC  380/220 V  3F+N' 2.0 'start' '#000000' $true
  C_Line $ex $ey ($ex+$W-14) $ey '#000000' 0.6
  C_Text ($ex+$W-14) ($ey-2) '' 1.5 'start' '#000000'

  # poste / ramal de conexao
  $xp = $ex + 8
  C_Line $xp $ey $xp ($ey+10) '#000000' 0.5
  C_Text ($xp+2) ($ey+6) 'ramal de conexao aereo' 1.5 'start' '#666666'
  C_Text ($xp+2) ($ey+8.5) '10 mm2 Cu (Celesc)' 1.5 'start' '#666666'

  # QM
  $yq = $ey + 12
  C_Rect ($xp-14) $yq 44 30 '#ffe9f2' '#000000' 0.5
  C_Text ($xp+8) ($yq+3.6) 'QM  -  QUADRO DE MEDICAO' 2.0 'middle' '#000000' $true
  # medidor
  C_Circle ($xp-6) ($yq+11) 3.2 '#ffffff' '#000000' 0.4
  C_Text ($xp-6) ($yq+11.8) 'kWh' 1.6 'middle' '#000000' $true
  C_Line $xp ($yq) $xp ($yq+7) '#000000' 0.5
  # disjuntor geral
  SimDisj ($xp+4) ($yq+8) '63 A' $true
  C_Text ($xp+4) ($yq+19) 'curva C - Icu 4,5 kA' 1.4 'middle' '#666666'
  # DPS
  C_Rect ($xp+16) ($yq+8) 5 5 '#fff3cc' '#000000' 0.35
  C_Text ($xp+18.5) ($yq+11.6) 'DPS' 1.5 'middle' '#000000' $true
  C_Text ($xp+18.5) ($yq+16) 'CL.II 275V' 1.3 'middle' '#666666'
  C_Text ($xp+18.5) ($yq+18) '20 kA' 1.3 'middle' '#666666'
  # aterramento / separacao PEN
  C_Line ($xp+8) ($yq+24) ($xp+8) ($yq+29) '#000000' 0.4
  for ($i=0; $i -lt 3; $i++) {
    $w2 = 5 - $i*1.6
    C_Line ($xp+8-$w2/2) ($yq+29+$i*1.2) ($xp+8+$w2/2) ($yq+29+$i*1.2) '#000000' 0.4
  }
  C_Text ($xp+14) ($yq+30) 'BEP - separacao PEN -> N + PE' 1.4 'start' '#666666'
  C_Text ($xp+14) ($yq+32.5) 'haste 5/8" x 2400 mm - 16 mm2 Cu' 1.4 'start' '#666666'

  # ramal de entrada -> QGBT
  $yr = $yq + 44
  C_Line ($xp+8) ($yq+30) ($xp+8) $yr '#000000' 0.6
  C_Text ($xp+11) ($yr-6) 'ramal de entrada: 3F+N+PE  4x16 mm2 + 16 mm2' 1.5 'start' '#000000'
  C_Text ($xp+11) ($yr-3.5) 'eletroduto 1 1/2" (DN 40)' 1.5 'start' '#666666'

  # QGBT
  C_Rect ($xp-14) $yr 78 22 '#ededed' '#000000' 0.5
  C_Text ($xp-11) ($yr+4) 'QGBT - QUADRO GERAL DE BAIXA TENSAO' 2.0 'start' '#000000' $true
  SimDisj ($xp-4) ($yr+6) '50 A' $true
  # barramento e derivacoes
  $xb = $xp + 12
  C_Line $xb ($yr+8) ($xb+46) ($yr+8) '#000000' 0.9
  $der = @(@('QDT-E','32 A','6 mm2','#0050c8'), @('QDT-P','20 A','4 mm2','#c85000'), @('CCM','20 A','4 mm2','#008040'))
  $dx = $xb + 6
  foreach ($d in $der) {
    C_Line $dx ($yr+8) $dx ($yr+13) '#000000' 0.35
    SimDisjPeq ($dx-1.5) ($yr+13.5) $d[1].Replace(' A','')
    C_Text $dx ($yr+19.5) $d[0] 1.8 'middle' $d[3] $true
    C_Text $dx ($yr+21.5) $d[2] 1.4 'middle' '#666666'
    $dx += 15
  }
}

# ================================================================ A2 — LEGENDA
function BlocoLegenda([double]$legX,[double]$legY,[double]$W,[double]$H) {
  C_Layer 'LEGENDA'
  TituloBloco $legX $legY $W 'LEGENDA'
  $itens = @(
    @{tipo='luz_hb';  txt='Luminaria LED highbay no teto (producao)'},
    @{tipo='luz_pn';  txt='Luminaria LED de embutir / plafon'},
    @{tipo='tom_b';   txt='Tomada baixa 2P+T - h = 0,30 m'},
    @{tipo='tom_m';   txt='Tomada media 2P+T - h = 1,20/1,30 m'},
    @{tipo='tom_a';   txt='Tomada alta 2P+T - h = 2,25 m (ilum. emergencia)'},
    @{tipo='tue';     txt='Tomada de uso especifico (TUE)'},
    @{tipo='int1';    txt='Interruptor simples'},
    @{tipo='int2';    txt='Interruptor de 2 secoes'},
    @{tipo='intp';    txt='Interruptor paralelo (three-way)'},
    @{tipo='sensor';  txt='Sensor de presenca'},
    @{tipo='motor';   txt='Motor eletrico trifasico'},
    @{tipo='quadro';  txt='Quadro eletrico (QM / QGBT / QDT / CCM)'},
    @{tipo='eletr';   txt='Eletroduto no teto - marcas = n. de condutores'},
    @{tipo='ret';     txt='Retorno do interruptor para a luminaria'}
  )
  $nCol = 2
  $porCol = 7                       # 14 itens em 2 colunas de 7
  $cw = ($W - 2) / $nCol
  $lh = ($H - 11) / $porCol
  $idx = 0
  foreach ($it in $itens) {
    $iCol = [math]::Floor($idx / $porCol)
    $iLin = $idx - ($iCol * $porCol)
    $sx = $legX + 2 + ($iCol * $cw) + 6
    $sy = $legY + 10 + ($iLin * $lh) + ($lh / 2)
    $idx++
    switch ($it.tipo) {
      'luz_hb' { C_Circle $sx $sy 2.0 '#ffffff' '#000000' 0.35; C_Line ($sx-1.4) ($sy-1.4) ($sx+1.4) ($sy+1.4) '#000000' 0.25; C_Line ($sx-1.4) ($sy+1.4) ($sx+1.4) ($sy-1.4) '#000000' 0.25 }
      'luz_pn' { C_Rect ($sx-3) ($sy-1.1) 6 2.2 '#ffffff' '#000000' 0.3; C_Line ($sx-3) $sy ($sx+3) $sy '#000000' 0.2 }
      'tom_b'  { C_Arc $sx $sy 2.0 180 360 '#222222' '#000000' 0.25 $true; C_Line ($sx-2) $sy ($sx+2) $sy '#000000' 0.3 }
      'tom_m'  { C_Arc $sx $sy 2.0 180 360 '#1a4a9a' '#000000' 0.25 $true; C_Line ($sx-2) $sy ($sx+2) $sy '#000000' 0.3 }
      'tom_a'  { C_Arc $sx $sy 2.0 180 360 '#1a7a1a' '#000000' 0.25 $true; C_Line ($sx-2) $sy ($sx+2) $sy '#000000' 0.3 }
      'tue'    { C_Arc $sx $sy 2.3 180 360 '#cc6600' '#000000' 0.3 $true; C_Line ($sx-2.3) $sy ($sx+2.3) $sy '#000000' 0.3; C_Line $sx $sy $sx ($sy-1.8) '#ffffff' 0.4 }
      'int1'   { C_Circle $sx $sy 1.0 '#ffffff' '#000000' 0.3; C_Line $sx ($sy-1) ($sx+1) ($sy-2.6) '#000000' 0.3 }
      'int2'   { C_Circle $sx $sy 1.0 '#ffffff' '#000000' 0.3; C_Line ($sx-0.5) ($sy-1) ($sx-1) ($sy-2.6) '#000000' 0.3; C_Line ($sx+0.5) ($sy-1) ($sx+1) ($sy-2.6) '#000000' 0.3 }
      'intp'   { C_Circle $sx $sy 1.0 '#ffffff' '#000000' 0.3; C_Line $sx ($sy-1) ($sx+1) ($sy-2.6) '#000000' 0.3; C_Text ($sx-2.6) ($sy-2.2) 'PAR' 1.2 'middle' '#0050c8' $true }
      'sensor' { C_Circle $sx $sy 1.5 '#ffffff' '#000000' 0.35; C_Text $sx ($sy+0.7) 'S' 2.0 'middle' '#000000' $true; C_Arc $sx $sy 2.6 -55 55 $null '#000000' 0.25 $false }
      'motor'  { C_Circle $sx $sy 2.4 '#ffffff' '#000000' 0.4; C_Text $sx ($sy+0.9) 'M' 2.6 'middle' '#000000' $true }
      'quadro' { C_Rect ($sx-3.5) ($sy-2) 7 4 '#dddddd' '#000000' 0.5; C_Line ($sx-3.5) ($sy+2) ($sx+3.5) ($sy-2) '#666666' 0.2 }
      'eletr'  { C_Line ($sx-4) $sy ($sx+4) $sy '#000000' 0.4; for ($k=0;$k -lt 3;$k++){ C_Line ($sx-1+$k) ($sy-1.4) ($sx-1+$k) ($sy+1.4) '#000000' 0.3 } }
      'ret'    { C_Line ($sx-4) $sy ($sx+4) $sy '#9900aa' 0.4; C_Line ($sx-0.5) ($sy-1.4) ($sx-0.5) ($sy+1.4) '#9900aa' 0.3; C_Line ($sx+0.5) ($sy-1.4) ($sx+0.5) ($sy+1.4) '#9900aa' 0.3 }
    }
    C_Text ($sx+6) ($sy+0.8) $it.txt 1.75 'start' '#000000'
  }
  C_Rect $legX $legY $W $H $null '#000000' 0.5
}

# ================================================================ B3 — ROTULO
function BlocoRotulo([double]$X,[double]$Y,[double]$W,[double]$H) {
  C_Layer 'ROTULO'
  C_Rect $X $Y $W $H $null '#000000' 0.7
  $h1 = $H*0.30; $h2 = $H*0.22; $h3 = $H*0.22; $h4 = $H - $h1 - $h2 - $h3

  # faixa 1 - instituicao
  C_Rect $X $Y $W $h1 '#f0f0f0' '#000000' 0.4
  C_Text ($X+$W/2) ($Y+$h1*0.42) 'INSTITUTO FEDERAL DE SANTA CATARINA - IFSC' 2.3 'middle' '#000000' $true
  C_Text ($X+$W/2) ($Y+$h1*0.78) 'Campus Florianopolis  -  DAELN  -  Instalacoes Eletricas' 1.9 'middle' '#333333'

  # faixa 2 - titulo do projeto
  $y2 = $Y + $h1
  C_Rect $X $y2 $W $h2 $null '#000000' 0.4
  C_Text ($X+2) ($y2+$h2*0.45) 'PROJETO ELETRICO INDUSTRIAL BASICO' 2.6 'start' '#000000' $true
  C_Text ($X+2) ($y2+$h2*0.85) 'Galpao industrial de pequeno porte - 15,00 x 12,00 m - 180 m2' 1.8 'start' '#333333'

  # faixa 3 - campos em branco
  $y3 = $y2 + $h2
  C_Rect $X $y3 $W $h3 $null '#000000' 0.4
  $cw = $W/2
  C_Line ($X+$cw) $y3 ($X+$cw) ($y3+$h3) '#000000' 0.4
  C_Text ($X+2) ($y3+3.2) 'ALUNO(S):' 1.7 'start' '#666666' $true
  C_Line ($X+2) ($y3+$h3-2) ($X+$cw-2) ($y3+$h3-2) '#000000' 0.25
  C_Text ($X+$cw+2) ($y3+3.2) 'MATRICULA:' 1.7 'start' '#666666' $true
  C_Line ($X+$cw+2) ($y3+$h3-2) ($X+$W-2) ($y3+$h3-2) '#000000' 0.25

  # faixa 4 - dados do desenho
  $y4 = $y3 + $h3
  $colx = @(0.0, ($W*0.28), ($W*0.50), ($W*0.72), $W)
  for ($i=1; $i -lt 4; $i++) { C_Line ($X+$colx[$i]) $y4 ($X+$colx[$i]) ($y4+$h4) '#000000' 0.4 }
  $lbl = @('PROF.:','ESCALA:','DATA:','PRANCHA:')
  $val = @('Fernando L. R. Mussoi','1:50','____ / ____ / ______','01 / 01')
  for ($i=0; $i -lt 4; $i++) {
    C_Text ($X+$colx[$i]+1.5) ($y4+3.0) $lbl[$i] 1.6 'start' '#666666' $true
    C_Text ($X+$colx[$i]+1.5) ($y4+$h4-1.8) $val[$i] 1.9 'start' '#000000' $true
  }
}
