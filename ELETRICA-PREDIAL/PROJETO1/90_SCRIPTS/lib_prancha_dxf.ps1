# ============================================================================
# BLOCOS DA PRANCHA (unifilar, tabela, legenda, rotulo, moldura)
# Tudo desenhado em MILIMETROS DE PAPEL e convertido para o model space
# multiplicando por 50 (escala 1:50), de modo que a folha A2 ocupa
# 29700 x 21000 unidades do modelo.
# ============================================================================

$script:PE = 40.0                                   # papel -> modelo
function PP([double]$mmPapel) { $mmPapel * $script:PE }
function PT([double]$mmPapel) { $mmPapel * $script:PE }   # altura de texto

function Txt([double]$x,[double]$y,[string]$s,[double]$h,[string]$lay,[string]$just='L',[double]$rot=0) {
  DXF_Texto (PP $x) (PP $y) $s (PT $h) $lay $just $rot
}
function Lin([double]$x1,[double]$y1,[double]$x2,[double]$y2,[string]$lay,[string]$lt='BYLAYER') {
  DXF_Linha (PP $x1) (PP $y1) (PP $x2) (PP $y2) $lay 256 $lt
}
function Ret([double]$x,[double]$y,[double]$w,[double]$h,[string]$lay) {
  DXF_Poli @(@((PP $x),(PP $y)), @((PP ($x+$w)),(PP $y)), @((PP ($x+$w)),(PP ($y+$h))), @((PP $x),(PP ($y+$h)))) $lay $true
}
function Blk([string]$nome,[double]$x,[double]$y,[string]$lay,[double]$rot=0,[double]$esc=1.0) {
  DXF_Insere $nome (PP $x) (PP $y) ($script:PE*$esc) $rot $lay
}

# ---------------------------------------------------------------- MOLDURA
# NBR 10068: margem de 25 mm a esquerda (arquivamento) e 10 mm nas demais.
# NBR 13142: marcas de dobra para A4 (210 x 297).
function Moldura([double]$W,[double]$H) {
  Ret 0 0 $W $H 'MOLDURA-BORDA'
  Ret 25 10 ($W-35) ($H-20) 'MOLDURA'
  # marcas de dobra — A2 (594x420) dobra em A4: vincos verticais a cada 210 mm
  # a partir da direita, e um vinco horizontal no meio (420/2 = 210... usa 297)
  foreach ($xv in @(174.0, 384.0)) {
    Lin $xv 0 $xv 6 'COTAS'
    Lin $xv $H $xv ($H-6) 'COTAS'
  }
  Lin 0 210 6 210 'COTAS'
  Lin $W 210 ($W-6) 210 'COTAS'
  Txt 8 4 'marcas de dobra - NBR 13142 (A2 para A4)' 2.0 'COTAS' 'L'
}

function TituloBloco([double]$x,[double]$y,[double]$w,[double]$h,[string]$titulo) {
  Ret $x $y $w $h 'MOLDURA'
  Lin $x ($y+$h-7) ($x+$w) ($y+$h-7) 'MOLDURA'
  Txt ($x+3) ($y+$h-5) $titulo 3.6 'TITULO' 'L'
}

# ============================================================== UNIFILAR
# Ramal no padrao da referencia:
#   barramento | fase | [DR] | "DDR" | disjuntor(arco) + corrente | nome | secao
function RamalUnifilar([double]$xb,[double]$y,[double]$larg,[string]$fase,[bool]$temDR,
                       [string]$corrente,[string]$nome,[string]$secao,[string]$lay='UNIFILAR') {
  $x = $xb
  Lin $x $y ($x+$larg) $y $lay
  if ($fase) { Txt ($x+1.5) ($y+0.9) $fase 2.4 'UNI-TEXTO' 'L' }
  $xc = $x + 6
  if ($temDR) {
    Blk 'UNI_DR' ($xc+2) $y $lay
    $xc += 6
  }
  Blk 'UNI_DISJ' ($xc+4) $y $lay
  # A corrente vai NA linha, como coluna antes da secao: acima do disjuntor ela
  # ou batia no arco do simbolo ou invadia o ramal de cima, conforme o passo.
  $xn = $xc + 8
  Txt ($xn+1.5) ($y+0.9) $nome 2.5 'UNI-TEXTO' 'L'
  if ($corrente) { Txt ($x+$larg-20) ($y+0.9) $corrente 2.2 'UNI-TEXTO' 'R' }
  if ($secao) { Txt ($x+$larg-1) ($y+0.9) $secao 2.3 'UNI-TEXTO' 'R' }
}

# Quadro completo, com os ramais distribuidos em COLUNAS para caber na folha.
function QuadroUnifilar([double]$x,[double]$y,[double]$w,[string]$geral,
                        [bool]$comDPS,[bool]$comDDR,$ramais,[int]$reservas,
                        [double]$passo=4.3,[int]$ncol=2,[double]$larguraRamal=0) {
  # cabecalho compacto: disjuntor geral + notas de DPS/DDR numa linha.
  # O recuo de 13 mm e o que mantem a corrente do disjuntor geral (texto
  # alinhado a direita) dentro da moldura do bloco.
  $xb = $x + 13
  Blk 'UNI_DISJ' $xb $y 'UNIFILAR'
  Txt ($xb-6) ($y+0.4) $geral 2.4 'UNI-TEXTO' 'R'
  $nota = '3F+N+PE'
  if ($comDPS) { $nota += '   |   DPS classe II  Uc 275 V  In 20 kA' }
  if ($comDDR) { $nota += '   |   DDR 4P 40 A 30 mA tipo A' }
  Txt ($xb+6) ($y-0.6) $nota 2.1 'UNI-TEXTO' 'L'
  if ($comDPS) { Blk 'UNI_DPS' ($xb+3) ($y-7) 'UNIFILAR' ; Blk 'ATERRAMENTO' ($xb+3) ($y-12) 'UNIFILAR' }
  if ($comDDR) { Blk 'UNI_DR' ($xb+14) ($y-7) 'UNIFILAR' }
  $yTopo = if ($comDPS -or $comDDR) { $y - 18 } else { $y - 7 }

  $todos = @($ramais)
  for ($k=0; $k -lt $reservas; $k++) { $todos += @{ fase=''; dr=$false; disj=''; nome='RESERVA'; sec='' } }
  $n = $todos.Count
  $porCol = [math]::Ceiling($n / [double]$ncol)
  $cw = $w / $ncol
  $lr = if ($larguraRamal -gt 0) { $larguraRamal } else { $cw - 6 }

  for ($c=0; $c -lt $ncol; $c++) {
    $xc = $x + ($c * $cw) + 8
    $ini2 = $c * $porCol
    $fim2 = [math]::Min($ini2 + $porCol, $n) - 1
    if ($ini2 -gt $fim2) { continue }
    $yIni = $yTopo
    $yFim = $yTopo - (($fim2 - $ini2 + 1) * $passo)
    Lin $xc $yIni $xc $yFim 'UNI-BARRA'
    for ($i=$ini2; $i -le $fim2; $i++) {
      $r = $todos[$i]
      $yr = $yTopo - (($i - $ini2) * $passo) - $passo/2
      if ($r.nome -eq 'RESERVA') {
        Lin $xc $yr ($xc+10) $yr 'UNIFILAR'
        Txt ($xc+12) ($yr+0.9) 'RESERVA' 2.5 'UNI-TEXTO' 'L'
      } else {
        RamalUnifilar $xc $yr $lr $r.fase $r.dr $r.disj $r.nome $r.sec
      }
    }
  }
  return ($yTopo - ($porCol * $passo))
}
# ------------------------------------------------- DETALHE DE PARTIDA DIRETA
function DetalhePartidaDireta([double]$x,[double]$y,[double]$w) {
  Txt $x ($y+4) 'DETALHE - PARTIDA DIRETA DOS MOTORES DO CCM' 2.6 'TITULO' 'L'
  $yl = $y - 4
  Lin $x $yl ($x+6) $yl 'UNIFILAR'
  Txt $x ($yl+2.2) '3F' 2.0 'UNI-TEXTO' 'L'
  Blk 'UNI_DISJ' ($x+10) $yl 'UNIFILAR'
  Txt ($x+10) ($yl+5.2) '6 A' 2.2 'UNI-TEXTO' 'C'
  Txt ($x+10) ($yl-5.4) 'disjuntor-motor' 1.9 'UNI-TEXTO' 'C'
  Lin ($x+14) $yl ($x+20) $yl 'UNIFILAR'
  Blk 'UNI_CONTATOR' ($x+24) $yl 'UNIFILAR'
  Txt ($x+24) ($yl-5.4) 'contator' 1.9 'UNI-TEXTO' 'C'
  Lin ($x+28) $yl ($x+34) $yl 'UNIFILAR'
  Blk 'UNI_RELE' ($x+37) $yl 'UNIFILAR'
  Txt ($x+37) ($yl-5.4) 'rele termico' 1.9 'UNI-TEXTO' 'C'
  Lin ($x+40) $yl ($x+46) $yl 'UNIFILAR'
  Blk 'MOTOR' ($x+50) $yl 'UNIFILAR'
  Txt ($x+50) ($yl-6.4) 'motor 3~' 1.9 'UNI-TEXTO' 'C'
  Txt $x ($yl-11) 'Repete-se para M1 a M6. Rele regulado em I_n: 1,3 A (1 CV) e 2,9 A (2 CV).' 2.0 'UNI-TEXTO' 'L'
  Txt $x ($yl-14.4) 'R1 (aquecedor resistivo) usa apenas disjuntor curva B, sem contator.' 2.0 'UNI-TEXTO' 'L'
}

# ================================================================== TABELA
function Tabela([double]$x,[double]$y,[double]$w,[double]$h,$colunas,$linhas,[double]$hCab=7.0,[double]$hLin=5.2) {
  $tot = 0.0; foreach ($c in $colunas) { $tot += $c.w }
  $k = $w / $tot
  # cabecalho
  $cx = $x
  Ret $x ($y+$h-$hCab) $w $hCab 'TABELA'
  foreach ($c in $colunas) {
    $cw = $c.w * $k
    Txt ($cx+$cw/2) ($y+$h-$hCab+2.5) $c.n 2.5 'TABELA-TXT' 'C'
    if ($cx -gt $x) { Lin $cx ($y+$h-$hCab) $cx ($y+$h) 'TABELA' }
    $cx += $cw
  }
  # linhas
  $yy = $y + $h - $hCab
  foreach ($l in $linhas) {
    $yy -= $hLin
    if ($yy -lt $y) { break }
    Lin $x $yy ($x+$w) $yy 'TABELA'
    $cx = $x
    for ($i=0; $i -lt $colunas.Count; $i++) {
      $cw = $colunas[$i].w * $k
      $v = if ($i -lt $l.Count) { [string]$l[$i] } else { '' }
      $just = $colunas[$i].a
      $tx = switch ($just) { 'C' { $cx + $cw/2 } 'R' { $cx + $cw - 1.5 } default { $cx + 1.5 } }
      Txt $tx ($yy+1.7) $v 2.5 'TABELA-TXT' $just
      if ($cx -gt $x) { Lin $cx $yy $cx ($yy+$hLin) 'TABELA' }
      $cx += $cw
    }
  }
  Ret $x $y $w $h 'TABELA'
  return $yy
}

# ================================================================= LEGENDA
function Legenda([double]$x,[double]$y,[double]$w,[double]$h,$itens,[int]$colunas=2,[double]$escSimb=1.0) {
  $porCol = [math]::Ceiling($itens.Count / $colunas)
  $cw = $w / $colunas
  $lh = ($h - 10) / $porCol
  $i = 0
  foreach ($it in $itens) {
    $c = [math]::Floor($i / $porCol)
    $l = $i - ($c * $porCol)
    $sx = $x + ($c * $cw) + 6
    $sy = $y + $h - 13 - ($l * $lh)
    Blk $it[0] $sx $sy 'LEGENDA' 0 $escSimb
    Txt ($sx+7) ($sy-1) $it[1] 2.7 'LEGENDA-TXT' 'L'
    $i++
  }
}

# ================================================================== ROTULO
function Rotulo([double]$x,[double]$y,[double]$w,[double]$h,
                [string]$aluno='',[string]$matricula='',[string]$data='') {
  Ret $x $y $w $h 'ROTULO'
  $h1=$h*0.26; $h2=$h*0.20; $h3=$h*0.26; $h4=$h-$h1-$h2-$h3
  $y1=$y+$h-$h1
  Lin $x $y1 ($x+$w) $y1 'ROTULO'
  Txt ($x+$w/2) ($y1+$h1*0.55) 'INSTITUTO FEDERAL DE SANTA CATARINA - IFSC' 2.8 'ROTULO-TXT' 'C'
  Txt ($x+$w/2) ($y1+$h1*0.18) 'Campus Florianopolis - DAELN - Instalacoes Eletricas' 2.2 'ROTULO-TXT' 'C'

  $y2=$y1-$h2
  Lin $x $y2 ($x+$w) $y2 'ROTULO'
  Txt ($x+3) ($y2+$h2*0.52) 'PROJETO ELETRICO INDUSTRIAL BASICO' 3.2 'ROTULO-TXT' 'L'
  Txt ($x+3) ($y2+$h2*0.14) 'Galpao industrial de pequeno porte - 15,00 x 12,00 m - 180 m2' 2.1 'ROTULO-TXT' 'L'

  $y3=$y2-$h3
  Lin $x $y3 ($x+$w) $y3 'ROTULO'
  Lin ($x+$w*0.62) $y3 ($x+$w*0.62) $y2 'ROTULO'
  Txt ($x+3) ($y3+$h3*0.62) 'ALUNO(S):' 2.1 'ROTULO-TXT' 'L'
  Lin ($x+3) ($y3+$h3*0.22) ($x+$w*0.62-3) ($y3+$h3*0.22) 'ROTULO'
  if ($aluno) { Txt ($x+5) ($y3+$h3*0.32) $aluno 2.6 'ROTULO-TXT' 'L' }
  Txt ($x+$w*0.62+3) ($y3+$h3*0.62) 'MATRICULA:' 2.1 'ROTULO-TXT' 'L'
  Lin ($x+$w*0.62+3) ($y3+$h3*0.22) ($x+$w-3) ($y3+$h3*0.22) 'ROTULO'
  if ($matricula) { Txt ($x+$w*0.62+5) ($y3+$h3*0.32) $matricula 2.6 'ROTULO-TXT' 'L' }

  $cols = @(0.0, ($w*0.30), ($w*0.50), ($w*0.72), $w)
  for ($i=1; $i -lt 4; $i++) { Lin ($x+$cols[$i]) $y ($x+$cols[$i]) $y3 'ROTULO' }
  $lbl = @('PROFESSOR:','ESCALA:','DATA:','PRANCHA:')
  $dt = if ($data) { $data } else { '___/___/______' }
  $val = @('Fernando L. R. Mussoi','1:40',$dt,'01 / 01')
  for ($i=0; $i -lt 4; $i++) {
    Txt ($x+$cols[$i]+2) ($y+$h4*0.60) $lbl[$i] 1.9 'ROTULO-TXT' 'L'
    Txt ($x+$cols[$i]+2) ($y+$h4*0.18) $val[$i] 2.3 'ROTULO-TXT' 'L'
  }
}
