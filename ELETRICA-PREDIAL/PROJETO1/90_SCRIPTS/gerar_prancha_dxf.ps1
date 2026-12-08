# ============================================================================
# PRANCHA A2 COMPLETA EM DXF R2000 — monocromatica, plot 1:50
# Model space em milimetros reais; a folha A2 ocupa 29700 x 21000 unidades.
# TEXTO SOMENTE EM ASCII: o DXF R2000 usa a code page do desenho, nao UTF-8.
#
# LAYOUT DA FOLHA (milimetros de papel, origem no canto inferior esquerdo):
#   PLANTA      x  28..340   y 120..404
#   LEGENDA     x  28..180   y  14..114
#   DETALHES    x 186..340   y  14..114
#   TABELA      x 346..584   y 240..404
#   ENTRADA     x 346..584   y 188..236
#   QDT-E       x 346..464   y  94..184
#   QDT-P       x 468..584   y 142..184
#   CCM         x 468..584   y  94..140
#   ESCALAS     x 346..402   y  14..90
#   ROTULO      x 406..584   y  14..90
# ============================================================================
$ErrorActionPreference='Stop'
$raiz = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
. "$raiz\90_SCRIPTS\dxf_r2000.ps1"
. "$raiz\90_SCRIPTS\blocos_nbr5444.ps1"
. "$raiz\90_SCRIPTS\lib_anticolisao.ps1"
. "$raiz\90_SCRIPTS\lib_planta_dxf.ps1"
. "$raiz\90_SCRIPTS\lib_prancha_dxf.ps1"
. "$raiz\90_SCRIPTS\bloco_planta.ps1"
. "$raiz\90_SCRIPTS\lib_rota_eletroduto.ps1"

$arq  = Get-Content "$raiz\00_BASE\arquitetura.json" -Raw -Encoding UTF8 | ConvertFrom-Json
$pt   = Get-Content "$raiz\03_DESENHO\pontos.json"   -Raw -Encoding UTF8 | ConvertFrom-Json
$circuitos = & "$raiz\90_SCRIPTS\calc_circuitos.ps1" $raiz
[void](RotaCarregarMuros $arq)   # obstaculos para o roteamento do eletroduto
[void](RotCarregarParedes $arq)  # faces de parede, para orientar as tomadas

# Quadros e interruptores sao de parede: encosta o simbolo na face mais proxima.
# 2,4 mm = meia-altura do bloco de quadro (barra de fixacao); 1,5 mm = raio do
# circulo de interruptor. Feito ANTES do roteamento, para o eletroduto sair da
# posicao definitiva.
foreach ($q in $pt.quadros) {
  $s = SnapParede ([double]$q.x) ([double]$q.y) (2.4*$script:FSIMB) $script:ESCPLOT
  if ($s.preso) { $q.x = $s.x; $q.y = $s.y }
}
foreach ($lista in @($pt.tomadas, $pt.tomadas_altas, $pt.tue)) {
  foreach ($s0 in $lista) {
    $s = SnapParede ([double]$s0.x) ([double]$s0.y) 0.0 $script:ESCPLOT 0.45
    if ($s.preso) { $s0.x = $s.x; $s0.y = $s.y }
  }
}
foreach ($s0 in $pt.interruptores) {
  if ($s0.tipo -eq 'sensor') { continue }          # sensor e de teto
  $s = SnapParede ([double]$s0.x) ([double]$s0.y) (1.5*$script:FSIMB) $script:ESCPLOT
  if ($s.preso) { $s0.x = $s.x; $s0.y = $s.y }
}

# remove acentos e caracteres fora do ASCII (exigencia do DXF R2000)
function A([string]$s) {
  if (-not $s) { return '' }
  $n = $s.Normalize([Text.NormalizationForm]::FormD)
  $sb = New-Object System.Text.StringBuilder
  foreach ($ch in $n.ToCharArray()) {
    $cat = [Globalization.CharUnicodeInfo]::GetUnicodeCategory($ch)
    if ($cat -ne [Globalization.UnicodeCategory]::NonSpacingMark) { [void]$sb.Append($ch) }
  }
  $r = $sb.ToString()
  $r = $r -replace '[‐-―]','-' -replace '[‘’]',"'" -replace '[“”]','"'
  $r = $r -replace '[^\x20-\x7E]','?'
  return $r
}

DXF_Novo
DXF_Camada 'MOLDURA-BORDA' 7 70
DXF_Camada 'MOLDURA'       7 70
DXF_Camada 'TITULO'        7 35
DXF_Camada 'ARQ-PAREDE'    7 50
DXF_Camada 'ARQ-HACHURA'   7 13
DXF_Camada 'ARQ-ESQUADRIA' 7 25
DXF_Camada 'ARQ-TEXTO'     7 18
DXF_Camada 'ELE-ELETRODUTO' 7 35
DXF_Camada 'ELE-PONTO-LUZ' 7 35
DXF_Camada 'ELE-TOMADA'    7 35
DXF_Camada 'ELE-COMANDO'   7 35
DXF_Camada 'ELE-QUADRO'    7 50
DXF_Camada 'ELE-MAQUINA'   7 25
DXF_Camada 'ELE-TEXTO'     7 18
DXF_Camada 'COTAS'         7 25
DXF_Camada 'UNIFILAR'      7 35
DXF_Camada 'UNI-BARRA'     7 70
DXF_Camada 'UNI-TEXTO'     7 18
DXF_Camada 'TABELA'        7 25
DXF_Camada 'TABELA-TXT'    7 18
DXF_Camada 'LEGENDA'       7 35
DXF_Camada 'LEGENDA-TXT'   7 18
DXF_Camada 'ROTULO'        7 50
DXF_Camada 'ROTULO-TXT'    7 25
DefinirBlocosNBR

AC_Limpar
$W = 594.0; $H = 420.0
Moldura $W $H

# ============================================================ PLANTA BAIXA
TituloBloco 26 70 377 340 'PLANTA BAIXA - INSTALACOES ELETRICAS          esc. 1:40'
# 148 e nao 152: o QM fica 0,30 m FORA da parede norte e, mais alto, a caixa
# do medidor encostava na tarja de titulo do bloco da planta.
$plx = 28.0; $ply = 91.5
$ox = PP $plx; $oy = PP $ply
function PX2([double]$m) { $ox + (MM $m) }
function PY2([double]$m) { $oy + (MM (12.0 - $m)) }

foreach ($p in $arq.paredes) {
  $pts = @(@((PX2 $p.x1),(PY2 $p.y2)), @((PX2 $p.x2),(PY2 $p.y2)), @((PX2 $p.x2),(PY2 $p.y1)), @((PX2 $p.x1),(PY2 $p.y1)))
  DXF_Poli $pts 'ARQ-PAREDE' $true
  DXF_Hachura $pts 'ARQ-HACHURA' 'ANSI31' 40 0
}
foreach ($p in $arq.divisorias_leves) {
  DXF_Poli @(@((PX2 $p.x1),(PY2 $p.y2)), @((PX2 $p.x2),(PY2 $p.y2)), @((PX2 $p.x2),(PY2 $p.y1)), @((PX2 $p.x1),(PY2 $p.y1))) 'ARQ-ESQUADRIA' $true
}
foreach ($p in $arq.pilares) {
  $hh=$p.lado/2.0
  $pts = @(@((PX2 ($p.cx-$hh)),(PY2 ($p.cy+$hh))), @((PX2 ($p.cx+$hh)),(PY2 ($p.cy+$hh))), @((PX2 ($p.cx+$hh)),(PY2 ($p.cy-$hh))), @((PX2 ($p.cx-$hh)),(PY2 ($p.cy-$hh))))
  DXF_Poli $pts 'ARQ-PAREDE' $true
  DXF_Hachura $pts 'ARQ-HACHURA' 'ANSI31' 40 0
}
foreach ($e in $arq.esquadrias) {
  DXF_Linha (PX2 $e.x1) (PY2 $e.y) (PX2 $e.x2) (PY2 $e.y) 'ARQ-ESQUADRIA' 256
  DXF_Linha (PX2 $e.x1) ((PY2 $e.y)+40) (PX2 $e.x2) ((PY2 $e.y)+40) 'ARQ-ESQUADRIA' 256
}
foreach ($d in @(@(12.83,9.71,0.86),@(12.83,11.83,0.90))) {
  $dpx=PX2 $d[0]; $dpy=PY2 $d[1]; $dlg=MM $d[2]
  DXF_Linha $dpx $dpy $dpx ($dpy+$dlg) 'ARQ-ESQUADRIA' 256
  DXF_Arco $dpx $dpy $dlg 0 90 'ARQ-ESQUADRIA' 256 'TRACEJADA'
}
$dpx=PX2 9.72; $dpy=PY2 8.32; $dlg=MM 0.68
DXF_Linha $dpx $dpy ($dpx-$dlg) $dpy 'ARQ-ESQUADRIA' 256
DXF_Arco $dpx $dpy $dlg 90 180 'ARQ-ESQUADRIA' 256 'TRACEJADA'

foreach ($a in $arq.ambientes) {
  $cx = PX2 (($a.x1+$a.x2)/2.0); $cy = PY2 (($a.y1+$a.y2)/2.0)
  if ($a.id -eq 'PROD')  { $cy = PY2 1.15 }
  if ($a.id -eq 'CIRC')  { $cx = PX2 10.0; $cy = PY2 7.85 }
  # Copa e Almoxarifado sao pequenos demais para caber o nome dentro; o rotulo
  # vai na faixa aberta ao sul, deslocado dos nos de passagem (x 11,40 / 12,60
  # / 13,60 / 14,50) para nao ficar no meio do feixe de eletrodutos.
  if ($a.id -eq 'COPA')  { $cx = PX2 11.95; $cy = PY2 8.05 }
  if ($a.id -eq 'ALMOX') { $cx = PX2 14.05; $cy = PY2 8.05 }
  # banheiros: o centro geometrico coincide com a luminaria, o rotulo desce
  if ($a.id -eq 'BAN1')  { $cx = PX2 13.84; $cy = PY2 9.48 }
  if ($a.id -eq 'BAN2')  { $cx = PX2 13.84; $cy = PY2 11.50 }
  $nomeA = A $a.nome; $areaA = "$($a.area) m2"
  $wNome = AC_Larg $nomeA (TXH 3.9); $wArea = AC_Larg $areaA (TXH 3.0)
  AC_Registra ($cx - $wNome/2.0) ($cy - (TXH 0.8)) $wNome (TXH 3.8)
  AC_Registra ($cx - $wArea/2.0) ($cy - (TXH 4.8)) $wArea (TXH 3.0)
  DXF_Texto $cx $cy $nomeA (TXH 3.9) 'ARQ-TEXTO' 'C'
  DXF_Texto $cx ($cy - (TXH 4.6)) $areaA (TXH 3.0) 'ARQ-TEXTO' 'C'
}
foreach ($m in $pt.maquinas) {
  DXF_Poli @(@((PX2 $m.x1),(PY2 $m.y2)), @((PX2 $m.x2),(PY2 $m.y2)), @((PX2 $m.x2),(PY2 $m.y1)), @((PX2 $m.x1),(PY2 $m.y1))) 'ELE-MAQUINA' $true
  $nomeM = A $m.nome
  $mcx = PX2 (($m.x1+$m.x2)/2.0); $mcy = (PY2 $m.y1) + (TXH 2.2)
  $wMaq = AC_Larg $nomeM (TXH 3.5)
  AC_Registra ($mcx - $wMaq/2.0) ($mcy - (TXH 0.7)) $wMaq (TXH 3.3)
  DXF_Texto $mcx $mcy $nomeM (TXH 3.5) 'ARQ-TEXTO' 'C'
}

$todos = @()
foreach ($l in $pt.luminarias)    { $todos += [pscustomobject]@{id=$l.id;x=[double]$l.x;y=[double]$l.y;circ=$l.circ;amb=$l.amb} }
foreach ($t in $pt.tomadas)       { $todos += [pscustomobject]@{id=$t.id;x=[double]$t.x;y=[double]$t.y;circ=$t.circ;amb=$t.amb} }
foreach ($t in $pt.tue)           { $todos += [pscustomobject]@{id=$t.id;x=[double]$t.x;y=[double]$t.y;circ=$t.circ;amb=$t.amb} }
foreach ($t in $pt.tomadas_altas) { $todos += [pscustomobject]@{id=$t.id;x=[double]$t.x;y=[double]$t.y;circ=$t.circ;amb=$t.amb} }
foreach ($m in $pt.motores)       { $todos += [pscustomobject]@{id=$m.id;x=[double]$m.x;y=[double]$m.y;circ=$m.circ;amb='PROD'} }
$qpos=@{}; foreach ($q in $pt.quadros) { $qpos[$q.id]=@{x=[double]$q.x;y=[double]$q.y;amb=$q.amb} }

$ladoAlt = 1
$iCirc = 0
foreach ($g in ($todos | Group-Object circ)) {
  $cid=$g.Name; $q=$qpos[(QuadroDe $cid)]
  $desvCirc = ((($iCirc % 7) - 3) * 0.06); $iCirc++
  $trif = $cid -match '^(M[0-9]|R[0-9])'
  $tipos = if ($trif) { @('F','F','F','PE') } else { @('F','N','PE') }
  # Ordem dos pontos pela distancia REAL do eletroduto (com pedagio por porta),
  # nao pela distancia em linha reta. Isso dispensa o antigo reagrupamento por
  # ambiente: o proprio custo ja faz o tracado esgotar uma sala antes de passar
  # para a seguinte, que era o que evitava o vaivem pelo mesmo vao.
  # sem @() em volta: RotaOrdenar devolve ,@(...) e o @() extra aninharia
  $rota = RotaOrdenar @($g.Group) ([double]$q.x) ([double]$q.y)
  # As marcas de condutor vao em TODOS os trechos (convencao), mas o numero do
  # circuito e anotado so a cada 3 trechos — repeti-lo em cada vao deixaria a
  # planta ilegivel, e a pratica corrente e identificar o ramal de tempos em
  # tempos, nao vao a vao.
  $ax=$q.x; $ay=$q.y; $nTrecho=0
  foreach ($p in $rota) {
    foreach ($w in (RotaWaypoints $ax $ay ([double]$p.x) ([double]$p.y) $desvCirc)) {
      $cv = RotaCurvatura $ax $ay ([double]$w.x) ([double]$w.y) (0.12*$ladoAlt)
      # PY2 inverte Y: o lado do bojo escolhido em metros inverte no modelo
      $r = TrechoEletroduto (PX2 $ax) (PY2 $ay) (PX2 $w.x) (PY2 $w.y) (-$cv)
      if ($r) {
        $rot = if ($nTrecho % 3 -eq 0) { $cid } else { '' }
        MarcasCondutor $r[0] $r[1] $r[3] $tipos $rot
        $nTrecho++
      }
      $ax=$w.x; $ay=$w.y
    }
    $cv = RotaCurvatura $ax $ay ([double]$p.x) ([double]$p.y) (0.12*$ladoAlt)
    $r = TrechoEletroduto (PX2 $ax) (PY2 $ay) (PX2 $p.x) (PY2 $p.y) (-$cv)
    if ($r) {
      $rot = if ($nTrecho % 3 -eq 0) { $cid } else { '' }
      MarcasCondutor $r[0] $r[1] $r[3] $tipos $rot
      $nTrecho++
    }
    $ax=$p.x; $ay=$p.y; $ladoAlt = -$ladoAlt
  }
}
foreach ($s in $pt.interruptores) {
  if ($s.tipo -eq 'sensor') { continue }
  $cmds = if ($s.cmd.Length -gt 1) { $s.cmd.ToCharArray() } else { @($s.cmd) }
  foreach ($ch in $cmds) {
    $lumAlvo = $pt.luminarias | Where-Object { $_.cmd -eq "$ch" } |
      Sort-Object { [math]::Pow([double]$_.x-[double]$s.x,2)+[math]::Pow([double]$_.y-[double]$s.y,2) } | Select-Object -First 1
    if ($lumAlvo) {
      $rx=[double]$s.x; $ry=[double]$s.y
      foreach ($w in (RotaWaypoints $rx $ry ([double]$lumAlvo.x) ([double]$lumAlvo.y))) {
        [void](TrechoEletroduto (PX2 $rx) (PY2 $ry) (PX2 $w.x) (PY2 $w.y) 0.10)
        $rx=[double]$w.x; $ry=[double]$w.y
      }
      $cvr = RotaCurvatura $rx $ry ([double]$lumAlvo.x) ([double]$lumAlvo.y) 0.10
      $r = TrechoEletroduto (PX2 $rx) (PY2 $ry) (PX2 $lumAlvo.x) (PY2 $lumAlvo.y) (-$cvr)
      if ($r) { MarcasCondutor $r[0] $r[1] $r[3] @('R') "$ch" }
    }
  }
}
foreach ($l in $pt.luminarias) {
  $blk = switch ($l.tipo) { 'highbay' {'LUZ_HIGHBAY'} 'painel' {'LUZ_TUBULAR'} default {'LUZ_TETO'} }
  PontoLuz (PX2 $l.x) (PY2 $l.y) $blk ([string]$l.w) ([string]$l.circ) ([string]$l.cmd)
}
# o lado para onde a tomada abre vem da parede mais proxima (ver RotTomada)
function RotTom([double]$x,[double]$y) { return (RotTomada $x $y) }
foreach ($t in $pt.tomadas)       { $b = if([double]$t.h -ge 1.0){'TOM_MEDIA'}else{'TOM_BAIXA'}; Tomada (PX2 $t.x) (PY2 $t.y) $b (RotTom $t.x $t.y) $t.circ "$($t.va)VA" }
foreach ($t in $pt.tomadas_altas) { Tomada (PX2 $t.x) (PY2 $t.y) 'TOM_ALTA' (RotTom $t.x $t.y) $t.circ "$($t.va)VA" }
foreach ($t in $pt.tue)           { Tomada (PX2 $t.x) (PY2 $t.y) 'TOM_TUE' (RotTom $t.x $t.y) $t.circ "$($t.w)W" }
foreach ($s in $pt.interruptores) {
  $b = switch ($s.tipo) { 'sensor' {'SENSOR_PRES'} '2secoes' {'INT_DUPLO'} '3secoes' {'INT_TRIPLO'} 'paralelo' {'INT_PARALELO'} default {'INT_SIMPLES'} }
  Comando (PX2 $s.x) (PY2 $s.y) $b ([string]$s.cmd)
}
foreach ($m in $pt.motores) {
  $b = if ($m.cv -gt 0) { 'MOTOR' } else { 'AQUECEDOR' }
  DXF_Insere $b (PX2 $m.x) (PY2 $m.y) $script:ESCPLOT 0 'ELE-MAQUINA'
  DXF_Texto (PX2 $m.x) ((PY2 $m.y) - (TXH 5.6)) $m.circ (TXH 2.2) 'ELE-TEXTO' 'C'
  $rr = if ($m.cv -gt 0) { "$($m.cv) CV" } else { '3 kW' }
  DXF_Texto (PX2 $m.x) ((PY2 $m.y) - (TXH 8.4)) $rr (TXH 2.7) 'ELE-TEXTO' 'C'
}
foreach ($q in $pt.quadros) {
  $b = switch ($q.tipo) { 'medicao' {'QUADRO_MED'} 'geral' {'QUADRO_DIST'} default {'QUADRO_TERM'} }
  $qx = PX2 $q.x; $qy = PY2 $q.y
  DXF_Insere $b $qx $qy ($script:ESCPLOT*$script:FSIMB) 0 'ELE-QUADRO'
  AC_Reserva $qx $qy (4.0*$script:ESCPLOT)
  # Os quadros ficam na parede: o rotulo vai para o LADO DE DENTRO do galpao,
  # senao cai sobre a hachura do corte da alvenaria e some.
  if ([double]$q.y -lt 0.0) {
    # QM fica FORA do galpao, colado na moldura da planta: o rotulo vai ao lado
    AC_Texto ($qx + (MM 0.75)) $qy $q.id (TXH 3.4) 'ARQ-TEXTO' 'L' (TXH 4.1) $true | Out-Null
  } else {
    # 6,4 mm e nao 4,6: mais perto do simbolo a anticolisao nao achava vaga e
    # empurrava o rotulo para cima, isto e, para cima da parede
    $dir = if ([double]$q.y -lt 6.0) { -1.0 } else { 1.0 }
    AC_Texto $qx ($qy + $dir*(TXH (4.2*$script:FSIMB))) $q.id (TXH 3.4) 'ARQ-TEXTO' 'C' (TXH 4.1) $true | Out-Null
  }
}
Cota (PX2 0) (PY2 12.0) (PX2 15.0) (PY2 12.0) (MM -0.28) '15,00'
Cota (PX2 15.0) (PY2 12.0) (PX2 15.0) (PY2 0.0) (MM 0.30) '12,00'
EscalaGrafica (PX2 0.4) ((PY2 12.0) - (MM 0.62)) 5

# ====================================================== QUADRO DE CARGAS
TituloBloco 407 270 177 140 'QUADRO DOS CIRCUITOS TERMINAIS'
$cols = @(
  @{n='N';    w=7;  a='C'}, @{n='DESCRICAO'; w=44; a='L'},
  @{n='ILUM'; w=10; a='R'}, @{n='TUG';  w=10; a='R'},
  @{n='TUE';  w=10; a='R'}, @{n='MOT';  w=10; a='R'},
  @{n='F';    w=6;  a='C'}, @{n='COND mm2'; w=16; a='C'},
  @{n='DISJ'; w=9;  a='C'}, @{n='DR';   w=8;  a='C'},
  @{n='DUTO'; w=8;  a='C'}
)
$lin = @()
foreach ($c in $circuitos) {
  $ilum=''; $tug=''; $tue=''; $mot=''
  switch ($c.Tipo) {
    'ILUM'   { $ilum = "$($c.VA)" }
    'TUG'    { $tug  = "$($c.VA)" }
    'TUE'    { $tue  = "$($c.W)" }
    'MOTOR'  { $mot  = "$($c.VA)" }
    'RESIST' { $mot  = "$($c.VA)" }
  }
  $dr = if ($c.Quadro -eq 'QDT-E') { '30mA' } else { '-' }
  $lin += ,@($c.ID, (A $c.Desc), $ilum, $tug, $tue, $mot, $c.Fase, "$($c.Sadot)+$($c.Sadot)+$($c.PE)", "$($c.In)A", $dr, "$($c.Eletroduto)")
}
# 6,6 + 25 x 4,85 = 128 mm: a tabela passa a ocupar todo o bloco
$yFim = Tabela 409 280 173 122 $cols $lin 6.0 4.60
Txt 409 277.5 'CARGA INSTALADA 30193 W (34433 VA)   DEMANDA 25169 W (26494 VA)   I_D = 40,14 A   I_dim = 50,18 A' 2.0 'TABELA-TXT' 'L'
Txt 409 274.3 'RAMAL DE ENTRADA 3F+N+PE 4x16 mm2 + 16 mm2   DISJUNTOR GERAL 63 A   CELESC N-321.0001 CATEGORIA C2' 2.0 'TABELA-TXT' 'L'
Txt 409 271.2 'ILUM/TUG/MOT em VA; TUE em W. COND = fase+neutro+protecao. DUTO = diametro do eletroduto em mm.' 1.8 'TABELA-TXT' 'L'

# ====================================================== UNIFILAR DA ENTRADA
TituloBloco 407 212 177 54 'DIAGRAMA UNIFILAR DA ENTRADA DE ENERGIA'
# Todo o conteudo cabe entre y=201 e y=240: abaixo de 200 comeca a moldura do
# QDT-E, e era para la que a barra do QGBT escorria.
Lin 411.5 250 462 250 'UNI-BARRA'
Txt 464.3 249.3 'REDE CELESC 220/380 V 3F+N' 2.0 'UNI-TEXTO' 'L'
Lin 418.9 250 418.9 246 'UNIFILAR'
Blk 'UNI_MEDIDOR' 418.9 243 'UNIFILAR'
Txt 423.4 243 'QM - medicao' 2.1 'UNI-TEXTO' 'L'
Lin 418.9 240 418.9 237 'UNIFILAR'
Blk 'UNI_DISJ' 441.2 237 'UNIFILAR'
Lin 418.9 237 438.2 237 'UNIFILAR'
Txt 441.2 241.6 '63 A' 2.2 'UNI-TEXTO' 'C'
Txt 445.7 234.3 'curva C  Icu 4,5 kA' 1.9 'UNI-TEXTO' 'L'
Blk 'UNI_DPS' 476.9 237 'UNIFILAR'
Lin 444.2 237 476.9 237 'UNIFILAR'
Txt 480.6 237 'DPS classe II  Uc 275 V  In 20 kA' 1.9 'UNI-TEXTO' 'L'
Blk 'ATERRAMENTO' 418.9 233 'UNIFILAR'
Txt 423.4 231.6 'BEP - separacao PEN em N + PE   haste 5/8" x 2400 mm   16 mm2' 1.9 'UNI-TEXTO' 'L'
Lin 418.9 230 418.9 227 'UNIFILAR'
Txt 421.9 229 'ramal de entrada 4x16 mm2 + 16 mm2 - eletroduto 1 1/2"' 1.9 'UNI-TEXTO' 'L'
Txt 410 226.3 'QGBT - QUADRO GERAL DE BAIXA TENSAO' 2.4 'TITULO' 'L'
Blk 'UNI_DISJ' 423.4 221.5 'UNIFILAR'
Txt 427.8 222.7 '50 A' 2.2 'UNI-TEXTO' 'L'   # ao lado do simbolo, nao sobre o titulo
Lin 426.3 221.5 536.4 221.5 'UNI-BARRA'
foreach ($d in @(@(454.6,'QDT-E','32 A','6 mm2'), @(490.3,'QDT-P','20 A','4 mm2'), @(526,'CCM','20 A','4 mm2'))) {
  $dx=[double]$d[0]
  Lin $dx 221.5 $dx 219 'UNIFILAR'
  Blk 'UNI_DISJ' $dx 217.5 'UNIFILAR' 90
  Txt ($dx+4) 218.6 $d[2] 1.9 'UNI-TEXTO' 'L'
  Txt ($dx+4) 216 $d[3] 1.8 'UNI-TEXTO' 'L'
  Txt ($dx+4) 213.4 $d[1] 2.3 'TITULO' 'L'
}

# ====================================================== QUADROS TERMINAIS
function RamaisDe([string]$quadro) {
  $r=@()
  foreach ($c in ($circuitos | Where-Object { $_.Quadro -eq $quadro })) {
    $nm = (A $c.Desc)
    if ($nm.Length -gt 27) { $nm = $nm.Substring(0,26) + '.' }
    $r += ,@{ fase=$c.Fase; dr=($quadro -eq 'QDT-E'); disj="$($c.In)A"; nome="$($c.ID)  $nm"; sec="$($c.Sadot) mm2" }
  }
  return ,$r
}
TituloBloco 407 144 177 64 'QDT-E   QUADRO TERMINAL DOS ESCRITORIOS'
QuadroUnifilar 409 198 173 '32 A' $true $true (RamaisDe 'QDT-E') 4 4.0 2 | Out-Null
# o cabecalho (disjuntor geral + nota) precisa comecar ABAIXO da tarja do
# titulo, senao imprime sobre ela; dai a moldura um pouco mais alta
TituloBloco 407 108 177 32 'QDT-P   QUADRO TERMINAL DA PRODUCAO'
QuadroUnifilar 409 130 173 '20 A' $false $false (RamaisDe 'QDT-P') 2 3.7 2 | Out-Null
TituloBloco 407 70 177 34 'CCM   CENTRO DE CONTROLE DE MOTORES'
QuadroUnifilar 409 94 173 '20 A' $false $false (RamaisDe 'CCM') 3 3.3 2 | Out-Null

# ============================================================ LEGENDA
TituloBloco 26 10 150 56 'LEGENDA'
$itensLeg = @(
  @('LUZ_HIGHBAY','Luminaria LED highbay (producao)'),
  @('LUZ_TUBULAR','Luminaria LED de embutir'),
  @('LUZ_TETO','Ponto de luz no teto'),
  @('TOM_BAIXA','Tomada baixa  h = 0,30 m'),
  @('TOM_MEDIA','Tomada media  h = 1,20/1,30 m'),
  @('TOM_ALTA','Tomada alta  h = 2,25 m'),
  @('TOM_TUE','Tomada de uso especifico'),
  @('INT_SIMPLES','Interruptor simples'),
  @('INT_DUPLO','Interruptor de 2 secoes'),
  @('INT_PARALELO','Interruptor paralelo'),
  @('SENSOR_PRES','Sensor de presenca'),
  @('QUADRO_TERM','Quadro terminal / CCM'),
  @('QUADRO_DIST','Quadro de distribuicao'),
  @('QUADRO_MED','Quadro de medicao'),
  @('MOTOR','Motor eletrico trifasico'),
  @('AQUECEDOR','Aquecedor resistivo'),
  @('COND_FASE','Condutor fase'),
  @('COND_NEUTRO','Condutor neutro'),
  @('COND_RETORNO','Condutor retorno'),
  @('COND_TERRA','Condutor de protecao (PE)')
)
Legenda 28 12 146 52 $itensLeg 3 0.90

# ============================================================ DETALHES
TituloBloco 180 10 223 56 'DETALHES E NOTAS'
DetalhePartidaDireta 184 49 104
Txt 294 51 'NOTAS' 2.5 'TITULO' 'L'
# 12 notas em LINHA UNICA: as continuacoes indentadas contavam como linha e
# empurravam as duas ultimas para fora da moldura
$notas = @(
 '1. Condutores de cobre, isolacao PVC 70 C; maneira de instalar B1.',
 '2. f_t = 1,00 (escritorios) e 0,87 (producao); f_a = 0,70 (3 circuitos/duto).',
 '3. Secao minima: iluminacao 1,5 mm2; tomadas 2,5 mm2; chuveiro 4,0 mm2.',
 '4. Neutro de mesma secao da fase; condutor PE pela NBR-5410, tabela 58.',
 '5. Todos atendem I_B <= I_N <= I_Z e queda abaixo de 4 % (maximo 1,28 %).',
 '6. Eletrodutos de PVC rigido; diametro pela Tabela 21 (Mussoi, p. 49).',
 '7. Aterramento TN-S; separacao do PEN em N + PE no QM.',
 '8. DDR 30 mA em todos os circuitos do QDT-Escritorios.',
 '9. Demanda de 25,17 kW, contra o limite de 75 kW.',
 '10. Cotas em metros; demais dimensoes em milimetros.',
 '11. Planta 1:40; unifilares sem escala. Folha A2, dobra A4 (NBR 13142).',
 '12. Desenho monocromatico; penas de 0,70 a 0,13 mm (NBR 8403).'
)
$yn = 46
foreach ($n in $notas) { Txt 294 $yn $n 2.0 'UNI-TEXTO' 'L'; $yn -= 3.0 }

# ============================================================ ESCALAS E ROTULO
# bloco DADOS suprimido: o conteudo migrou para as notas e para o rotulo
Rotulo 409 10 175 56 (A 'MATEUS SALGADO BARBOZA COSTA') '202110810789' '08/10/2026'

$n = DXF_Salvar "$raiz\03_DESENHO\PRANCHA_A2_R2000.dxf"
"entidades no modelo: $n"
