# PLANTA BAIXA ELETRICA em DXF R2000, model space em milimetros reais, plot 1:50.
$ErrorActionPreference='Stop'
$raiz = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
. "$raiz\90_SCRIPTS\dxf_r2000.ps1"
. "$raiz\90_SCRIPTS\blocos_nbr5444.ps1"
. "$raiz\90_SCRIPTS\lib_anticolisao.ps1"
. "$raiz\90_SCRIPTS\lib_planta_dxf.ps1"

$arq = Get-Content "$raiz\00_BASE\arquitetura.json" -Raw -Encoding UTF8 | ConvertFrom-Json
$pt  = Get-Content "$raiz\03_DESENHO\pontos.json"   -Raw -Encoding UTF8 | ConvertFrom-Json
$circuitos = & "$raiz\90_SCRIPTS\calc_circuitos.ps1" $raiz
$infoCirc = @{}; foreach ($c in $circuitos) { $infoCirc[$c.ID] = $c }

DXF_Novo
AC_Limpar
# ---- camadas: TUDO cor 7 (monocromatico); hierarquia pela espessura (NBR 8403)
DXF_Camada 'ARQ-PAREDE'      7 50
DXF_Camada 'ARQ-HACHURA'     7 13
DXF_Camada 'ARQ-ESQUADRIA'   7 25
DXF_Camada 'ARQ-TEXTO'       7 18
DXF_Camada 'ELE-ELETRODUTO'  7 35
DXF_Camada 'ELE-PONTO-LUZ'   7 35
DXF_Camada 'ELE-TOMADA'      7 35
DXF_Camada 'ELE-COMANDO'     7 35
DXF_Camada 'ELE-QUADRO'      7 50
DXF_Camada 'ELE-MAQUINA'     7 25
DXF_Camada 'ELE-TEXTO'       7 18
DXF_Camada 'COTAS'           7 25
DefinirBlocosNBR

# ===================================================== ARQUITETURA
foreach ($p in $arq.paredes) {
  ParedeCorte (MM $p.x1) (MM (12.0-$p.y2)) (MM $p.x2) (MM (12.0-$p.y1))
}
foreach ($p in $arq.divisorias_leves) {
  $pts = @(@((MM $p.x1),(MM (12.0-$p.y2))), @((MM $p.x2),(MM (12.0-$p.y2))), @((MM $p.x2),(MM (12.0-$p.y1))), @((MM $p.x1),(MM (12.0-$p.y1))))
  DXF_Poli $pts 'ARQ-ESQUADRIA' $true
}
foreach ($p in $arq.pilares) {
  $h = $p.lado/2.0
  ParedeCorte (MM ($p.cx-$h)) (MM (12.0-$p.cy-$h)) (MM ($p.cx+$h)) (MM (12.0-$p.cy+$h))
}
foreach ($e in $arq.esquadrias) {
  Janela (MM $e.x1) (MM (12.0-$e.y)) (MM $e.x2) (MM (12.0-$e.y))
}

# portas: folha + arco de abertura nos vaos reais da planta
Porta (MM 12.83) (MM (12.0-9.71)) 'H' (MM 0.86)  1  1
Porta (MM 12.83) (MM (12.0-11.83)) 'H' (MM 0.90) 1  1
Porta (MM 9.72)  (MM (12.0-8.32)) 'V' (MM 0.68)  -1 1

# nomes dos ambientes
foreach ($a in $arq.ambientes) {
  $cx = MM (($a.x1+$a.x2)/2.0)
  $cy = MM (12.0 - ($a.y1+$a.y2)/2.0)
  if ($a.id -eq 'PROD')  { $cy = MM (12.0-1.15) }
  if ($a.id -eq 'CIRC')  { $cx = MM 10.0; $cy = MM (12.0-7.85) }
  if ($a.id -eq 'COPA')  { $cy = MM (12.0-7.95) }
  if ($a.id -eq 'ALMOX') { $cy = MM (12.0-7.95) }
  DXF_Texto $cx $cy $a.nome (TXH 3.0) 'ARQ-TEXTO' 'C'
  DXF_Texto $cx ($cy - (TXH 4.0)) ("$($a.area) m2") (TXH 2.2) 'ARQ-TEXTO' 'C'
}

# maquinas
foreach ($m in $pt.maquinas) {
  $pts = @(@((MM $m.x1),(MM (12.0-$m.y2))), @((MM $m.x2),(MM (12.0-$m.y2))), @((MM $m.x2),(MM (12.0-$m.y1))), @((MM $m.x1),(MM (12.0-$m.y1))))
  DXF_Poli $pts 'ELE-MAQUINA' $true
  DXF_Texto (MM (($m.x1+$m.x2)/2.0)) ((MM (12.0-$m.y1)) + (TXH 2.2)) $m.nome (TXH 2.6) 'ARQ-TEXTO' 'C'
}

# ===================================================== ELETRODUTOS
. "$raiz\90_SCRIPTS\bloco_planta.ps1"      # reaproveita a rota por portais e o 2-opt

$todos = @()
foreach ($l in $pt.luminarias)    { $todos += [pscustomobject]@{id=$l.id;x=[double]$l.x;y=[double]$l.y;circ=$l.circ;amb=$l.amb} }
foreach ($t in $pt.tomadas)       { $todos += [pscustomobject]@{id=$t.id;x=[double]$t.x;y=[double]$t.y;circ=$t.circ;amb=$t.amb} }
foreach ($t in $pt.tue)           { $todos += [pscustomobject]@{id=$t.id;x=[double]$t.x;y=[double]$t.y;circ=$t.circ;amb=$t.amb} }
foreach ($t in $pt.tomadas_altas) { $todos += [pscustomobject]@{id=$t.id;x=[double]$t.x;y=[double]$t.y;circ=$t.circ;amb=$t.amb} }
foreach ($m in $pt.motores)       { $todos += [pscustomobject]@{id=$m.id;x=[double]$m.x;y=[double]$m.y;circ=$m.circ;amb='PROD'} }

$qpos = @{}
foreach ($q in $pt.quadros) { $qpos[$q.id] = @{x=[double]$q.x; y=[double]$q.y; amb=$q.amb} }

$ladoAlt = 1
foreach ($g in ($todos | Group-Object circ)) {
  $cid = $g.Name
  $qd  = QuadroDe $cid
  $q   = $qpos[$qd]
  $trif = $cid -match '^(M[0-9]|R[0-9])'
  $tipos = if ($trif) { @('F','F','F','PE') } else { @('F','N','PE') }

  $rest = @($g.Group); $cx=$q.x; $cy=$q.y; $rota=@()
  while ($rest.Count -gt 0) {
    $best=$null; $bd=[double]::MaxValue
    foreach ($p in $rest) { $d=[math]::Sqrt([math]::Pow($p.x-$cx,2)+[math]::Pow($p.y-$cy,2)); if($d -lt $bd){$bd=$d;$best=$p} }
    $rota += $best; $cx=$best.x; $cy=$best.y
    $rest = @($rest | Where-Object { $_.id -ne $best.id })
  }
  $rota = Otimizar2opt $rota $q.x $q.y
  $ordemAmb=@(); $porAmb=@{}
  foreach ($p in $rota) { if(-not $porAmb.ContainsKey($p.amb)){$ordemAmb+=$p.amb;$porAmb[$p.amb]=@()}; $porAmb[$p.amb]+=$p }
  $rota=@(); foreach($a in $ordemAmb){ $rota += $porAmb[$a] }

  $px=$q.x; $py=$q.y; $ambAtual=$q.amb
  foreach ($p in $rota) {
    foreach ($w in (WaypointsEntre $ambAtual $p.amb)) {
      $r = TrechoEletroduto (MM $px) (MM (12.0-$py)) (MM $w.x) (MM (12.0-$w.y)) (0.12*$ladoAlt)
      if ($r) { MarcasCondutor $r[0] $r[1] $r[3] $tipos $cid }
      $px=$w.x; $py=$w.y
    }
    $r = TrechoEletroduto (MM $px) (MM (12.0-$py)) (MM $p.x) (MM (12.0-$p.y)) (0.12*$ladoAlt)
    if ($r) { MarcasCondutor $r[0] $r[1] $r[3] $tipos $cid }
    $px=$p.x; $py=$p.y; $ambAtual=$p.amb
    $ladoAlt = -$ladoAlt
  }
}

# retorno interruptor -> luminaria
foreach ($s in $pt.interruptores) {
  if ($s.tipo -eq 'sensor') { continue }
  $cmds = if ($s.cmd.Length -gt 1) { $s.cmd.ToCharArray() } else { @($s.cmd) }
  foreach ($ch in $cmds) {
    $lumAlvo = $pt.luminarias | Where-Object { $_.cmd -eq "$ch" } |
            Sort-Object { [math]::Pow([double]$_.x-[double]$s.x,2)+[math]::Pow([double]$_.y-[double]$s.y,2) } | Select-Object -First 1
    if ($lumAlvo) {
      $r = TrechoEletroduto (MM $s.x) (MM (12.0-$s.y)) (MM $lumAlvo.x) (MM (12.0-$lumAlvo.y)) 0.10
      if ($r) { MarcasCondutor $r[0] $r[1] $r[3] @('R') "$ch" }
    }
  }
}

# ===================================================== SIMBOLOS
foreach ($l in $pt.luminarias) {
  $blk = switch ($l.tipo) { 'highbay' {'LUZ_HIGHBAY'} 'painel' {'LUZ_TUBULAR'} default {'LUZ_TETO'} }
  PontoLuz (MM $l.x) (MM (12.0-$l.y)) $blk ([string]$l.w) '1' ([string]$l.cmd)
}

# orientacao da tomada conforme a parede mais proxima
function RotTomada([double]$x,[double]$y) {
  if ([math]::Abs($y - 0.17) -lt 0.08)  { return 180.0 }   # parede norte -> abre para baixo (sul)
  if ([math]::Abs($y - 5.56) -lt 0.08)  { return 180.0 }
  if ([math]::Abs($y - 5.71) -lt 0.08)  { return 0.0 }
  if ([math]::Abs($y - 11.83) -lt 0.08) { return 0.0 }     # parede sul -> abre para cima (norte)
  if ([math]::Abs($y - 8.39) -lt 0.08)  { return 0.0 }
  if ([math]::Abs($y - 9.84) -lt 0.08)  { return 0.0 }
  if ([math]::Abs($x - 0.15) -lt 0.08)  { return 270.0 }   # parede oeste -> abre para leste
  if ([math]::Abs($x - 14.85) -lt 0.08) { return 90.0 }    # parede leste -> abre para oeste
  if ($x -lt 7.5) { return 270.0 } else { return 90.0 }
}

foreach ($t in $pt.tomadas) {
  $blk = if ([double]$t.h -ge 1.0) { 'TOM_MEDIA' } else { 'TOM_BAIXA' }
  Tomada (MM $t.x) (MM (12.0-$t.y)) $blk (RotTomada $t.x $t.y) $t.circ ("$($t.va)VA")
}
foreach ($t in $pt.tomadas_altas) {
  Tomada (MM $t.x) (MM (12.0-$t.y)) 'TOM_ALTA' (RotTomada $t.x $t.y) $t.circ ("$($t.va)VA")
}
foreach ($t in $pt.tue) {
  Tomada (MM $t.x) (MM (12.0-$t.y)) 'TOM_TUE' (RotTomada $t.x $t.y) $t.circ ("$($t.w)W")
}
foreach ($s in $pt.interruptores) {
  $blk = switch ($s.tipo) { 'sensor' {'SENSOR_PRES'} '2secoes' {'INT_DUPLO'} '3secoes' {'INT_TRIPLO'} 'paralelo' {'INT_PARALELO'} default {'INT_SIMPLES'} }
  Comando (MM $s.x) (MM (12.0-$s.y)) $blk ([string]$s.cmd)
}
foreach ($m in $pt.motores) {
  $blk = if ($m.cv -gt 0) { 'MOTOR' } else { 'AQUECEDOR' }
  DXF_Insere $blk (MM $m.x) (MM (12.0-$m.y)) $script:ESCPLOT 0 'ELE-MAQUINA'
  DXF_Texto (MM $m.x) ((MM (12.0-$m.y)) - (TXH 5.6)) $m.circ (TXH 2.2) 'ELE-TEXTO' 'C'
  $r = if ($m.cv -gt 0) { "$($m.cv) CV" } else { '3 kW' }
  DXF_Texto (MM $m.x) ((MM (12.0-$m.y)) - (TXH 8.0)) $r (TXH 1.9) 'ELE-TEXTO' 'C'
}
foreach ($q in $pt.quadros) {
  $blk = switch ($q.tipo) { 'medicao' {'QUADRO_MED'} 'geral' {'QUADRO_DIST'} default {'QUADRO_TERM'} }
  DXF_Insere $blk (MM $q.x) (MM (12.0-$q.y)) $script:ESCPLOT 0 'ELE-QUADRO'
  DXF_Texto (MM $q.x) ((MM (12.0-$q.y)) + (TXH 4.4)) $q.id (TXH 2.6) 'ARQ-TEXTO' 'C'
}

# ===================================================== COTAS E ESCALA
Cota 0 0 (MM 15.0) 0 (MM -0.9) '15,00'
Cota (MM 15.0) 0 (MM 15.0) (MM 12.0) (MM -0.9) '12,00'
EscalaGrafica (MM 0.6) (MM -2.3) 5

DXF_Texto (MM 7.5) (MM -3.6) 'PLANTA BAIXA - INSTALACOES ELETRICAS' (TXH 5.0) 'ARQ-TEXTO' 'C'

$n = DXF_Salvar "$raiz\03_DESENHO\PLANTA_ELETRICA.dxf"
"entidades no modelo: $n"
