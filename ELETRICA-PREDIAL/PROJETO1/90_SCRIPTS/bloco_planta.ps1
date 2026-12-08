# Bloco A1 — PLANTA BAIXA ELETRICA. Desenha sobre o canvas ativo.

# soma o comprimento do trecho (converte mm de papel -> metros reais pela escala)
function AcumComp([string]$cid,[double]$x1,[double]$y1,[double]$x2,[double]$y2) {
  $mm = [math]::Sqrt([math]::Pow($x2-$x1,2) + [math]::Pow($y2-$y1,2))
  $m  = $mm / $script:ESC
  if (-not $script:CompCirc.ContainsKey($cid)) { $script:CompCirc[$cid] = 0.0 }
  $script:CompCirc[$cid] += $m
}

function CorCirc($c) {
  if ($c -like 'E*') { return '#0050c8' }   # QDT-E  azul
  if ($c -like 'P*') { return '#c85000' }   # QDT-P  laranja
  return '#008040'                          # CCM    verde
}
function QuadroDe($c) {
  if ($c -like 'E*') { return 'QDT-E' }
  if ($c -like 'P*') { return 'QDT-P' }
  return 'CCM'
}

# ---------------------------------------------------------------------------
# ROTEAMENTO POR PORTAIS
# O eletroduto nao pode atravessar parede: entre ambientes diferentes ele passa
# pelas aberturas reais da planta (portas e vaos de passagem).
# ---------------------------------------------------------------------------
$script:Portais = @(
  @{a='PROD'; b='CIRC';  x=9.86;  y=5.63 },
  @{a='CIRC'; b='TEC';   x=8.97;  y=7.10 },
  @{a='TEC';  b='COM';   x=4.17;  y=6.20 },
  @{a='CIRC'; b='REU';   x=9.38;  y=8.32 },
  # Copa e Almoxarifado NAO tem parede para a circulacao: o vao e toda a faixa
  # entre y=7,20 e y=8,25. Um portal pontual ali era um estrangulamento
  # artificial — e caia a 11 cm da luminaria L28 (12,19 / 7,61), que foi onde
  # se formou o no de arcos. Varios nos espalhados deixam cada circuito entrar
  # pelo ponto mais proximo do seu destino.
  @{a='CIRC'; b='COPA';  x=11.40; y=7.40 },
  @{a='CIRC'; b='COPA';  x=12.60; y=7.40 },
  @{a='CIRC'; b='ALMOX'; x=13.60; y=7.40 },
  @{a='CIRC'; b='ALMOX'; x=14.50; y=7.40 },
  @{a='CIRC'; b='BAN1';  x=12.78; y=9.28 },
  @{a='CIRC'; b='BAN2';  x=12.78; y=11.14 }
)

# menor sequencia de ambientes entre dois ambientes (busca em largura)
function CaminhoAmbientes([string]$de,[string]$para) {
  if ($de -eq $para) { return @($de) }
  $fila = New-Object System.Collections.Queue
  $fila.Enqueue(@($de))
  $visto = @{ $de = $true }
  while ($fila.Count -gt 0) {
    $cam = $fila.Dequeue()
    $ult = $cam[-1]
    foreach ($p in $script:Portais) {
      $viz = $null
      if ($p.a -eq $ult) { $viz = $p.b } elseif ($p.b -eq $ult) { $viz = $p.a }
      if ($viz -and -not $visto[$viz]) {
        $novo = $cam + $viz
        if ($viz -eq $para) { return $novo }
        $visto[$viz] = $true
        $fila.Enqueue($novo)
      }
    }
  }
  return @($de,$para)   # sem caminho conhecido: liga direto
}

function PortalEntre([string]$a,[string]$b) {
  foreach ($p in $script:Portais) {
    if (($p.a -eq $a -and $p.b -eq $b) -or ($p.b -eq $a -and $p.a -eq $b)) { return @($p.x,$p.y) }
  }
  return $null
}

# devolve a lista de pontos intermediarios (em metros) para ir de um ambiente a outro
function WaypointsEntre([string]$ambA,[string]$ambB) {
  $wp = @()
  $cam = CaminhoAmbientes $ambA $ambB
  for ($i=0; $i -lt $cam.Count-1; $i++) {
    $pt = PortalEntre $cam[$i] $cam[$i+1]
    if ($pt) { $wp += [pscustomobject]@{x=[double]$pt[0]; y=[double]$pt[1]} }
  }
  return ,@($wp)
}

# Refino 2-opt do traçado do eletroduto: inverte trechos enquanto isso encurtar
# o percurso total, o que na prática elimina os cruzamentos e o vaivém.
function Otimizar2opt($rota, [double]$qx, [double]$qy) {
  $n = $rota.Count
  if ($n -lt 3) { return $rota }
  $r = @($rota)
  function _d($ax,$ay,$bx,$by) { [math]::Sqrt([math]::Pow($ax-$bx,2)+[math]::Pow($ay-$by,2)) }
  function _custo($arr) {
    $c = _d $qx $qy $arr[0].x $arr[0].y
    for ($i=0; $i -lt $arr.Count-1; $i++) { $c += _d $arr[$i].x $arr[$i].y $arr[$i+1].x $arr[$i+1].y }
    return $c
  }
  $melhor = _custo $r
  $mudou = $true; $voltas = 0
  while ($mudou -and $voltas -lt 40) {
    $mudou = $false; $voltas++
    for ($i=0; $i -lt $n-1; $i++) {
      for ($j=$i+1; $j -lt $n; $j++) {
        $novo = New-Object object[] $n
        for ($k=0; $k -lt $i; $k++)      { $novo[$k] = $r[$k] }
        for ($k=$i; $k -le $j; $k++)     { $novo[$k] = $r[$j-($k-$i)] }   # inverte [i..j]
        for ($k=$j+1; $k -lt $n; $k++)   { $novo[$k] = $r[$k] }
        $c = _custo $novo
        if ($c -lt $melhor - 0.001) { $r = $novo; $melhor = $c; $mudou = $true }
      }
    }
  }
  return $r
}

function DesenharPlanta([string]$raiz) {
  $script:CompCirc = @{}   # comprimento de cada circuito, em metros
  $arq = Get-Content "$raiz\00_BASE\arquitetura.json" -Raw -Encoding UTF8 | ConvertFrom-Json
  $pt  = Get-Content "$raiz\03_DESENHO\pontos.json"   -Raw -Encoding UTF8 | ConvertFrom-Json

  # ---------------- ambientes (fundo) ----------------
  C_Layer 'ARQ-AMBIENTE'
  foreach ($a in $arq.ambientes) {
    $c = if ($a.zona -eq 'producao') { '#fdf6ef' } else { '#f1f6fc' }
    C_Rect (MX $a.x1) (MY $a.y1) (ML ($a.x2-$a.x1)) (ML ($a.y2-$a.y1)) $c $null 0
  }

  # ---------------- maquinas ----------------
  C_Layer 'ELE-MAQUINA'
  foreach ($m in $pt.maquinas) {
    C_Rect (MX $m.x1) (MY $m.y1) (ML ($m.x2-$m.x1)) (ML ($m.y2-$m.y1)) '#edf5ed' '#008040' 0.45
    C_Text (MX (($m.x1+$m.x2)/2)) ((MY $m.y1)-1.4) $m.nome 2.1 'middle' '#008040' $true
  }

  # ---------------- paredes ----------------
  C_Layer 'ARQ-PAREDE'
  foreach ($p in $arq.paredes) {
    C_Rect (MX $p.x1) (MY $p.y1) (ML ($p.x2-$p.x1)) (ML ($p.y2-$p.y1)) '#1a1a1a' '#1a1a1a' 0.12
  }
  foreach ($p in $arq.divisorias_leves) {
    C_Rect (MX $p.x1) (MY $p.y1) (ML ($p.x2-$p.x1)) (ML ($p.y2-$p.y1)) '#808080' '#808080' 0.12
  }
  foreach ($p in $arq.pilares) {
    C_Rect (MX ($p.cx-$p.lado/2)) (MY ($p.cy-$p.lado/2)) (ML $p.lado) (ML $p.lado) '#000000' '#000000' 0.12
  }

  C_Layer 'ARQ-ESQUADRIA'
  foreach ($e in $arq.esquadrias) {
    C_Line (MX $e.x1) (MY $e.y) (MX $e.x2) (MY $e.y) '#ffffff' 1.6
    C_Line (MX $e.x1) (MY $e.y) (MX $e.x2) (MY $e.y) '#000000' 0.25
  }

  # ---------------- nomes dos ambientes ----------------
  C_Layer 'TEXTO-AMBIENTE'
  foreach ($a in $arq.ambientes) {
    $cx = MX (($a.x1+$a.x2)/2); $cy = MY (($a.y1+$a.y2)/2)
    if ($a.id -eq 'PROD')  { $cy = MY 1.05 }
    if ($a.id -eq 'CIRC')  { $cx = MX 10.0; $cy = MY 7.85 }
    if ($a.id -eq 'COPA')  { $cy = MY 7.95 }
    if ($a.id -eq 'ALMOX') { $cy = MY 7.95 }
    C_Text $cx $cy $a.nome 2.7 'middle' '#7a7a7a' $true
    C_Text $cx ($cy+2.7) "$($a.area) m2" 1.9 'middle' '#9a9a9a'
  }

  # ---------------- eletrodutos ----------------
  $todos = @()
  foreach ($l in $pt.luminarias)    { $todos += [pscustomobject]@{id=$l.id;x=[double]$l.x;y=[double]$l.y;circ=$l.circ;amb=$l.amb} }
  foreach ($t in $pt.tomadas)       { $todos += [pscustomobject]@{id=$t.id;x=[double]$t.x;y=[double]$t.y;circ=$t.circ;amb=$t.amb} }
  foreach ($t in $pt.tue)           { $todos += [pscustomobject]@{id=$t.id;x=[double]$t.x;y=[double]$t.y;circ=$t.circ;amb=$t.amb} }
  foreach ($t in $pt.tomadas_altas) { $todos += [pscustomobject]@{id=$t.id;x=[double]$t.x;y=[double]$t.y;circ=$t.circ;amb=$t.amb} }
  foreach ($m in $pt.motores)       { $todos += [pscustomobject]@{id=$m.id;x=[double]$m.x;y=[double]$m.y;circ=$m.circ;amb='PROD'} }

  $qpos = @{}
  foreach ($q in $pt.quadros) { $qpos[$q.id] = @{x=[double]$q.x; y=[double]$q.y; amb=$q.amb} }

  C_Layer 'ELE-ELETRODUTO'
  foreach ($g in ($todos | Group-Object circ)) {
    $cid = $g.Name
    $cor = CorCirc $cid
    $q = $qpos[(QuadroDe $cid)]
    $nfios = if ($cid -match '^(M[0-9]|R[0-9])') { 4 } else { 3 }
    # --- 1) caminho inicial pelo vizinho mais proximo, partindo do quadro ---
    $rest = @($g.Group)
    $cx = $q.x; $cy = $q.y
    $rota = @()
    while ($rest.Count -gt 0) {
      $best = $null; $bd = [double]::MaxValue
      foreach ($p in $rest) {
        $d = [math]::Sqrt([math]::Pow($p.x-$cx,2) + [math]::Pow($p.y-$cy,2))
        if ($d -lt $bd) { $bd = $d; $best = $p }
      }
      $rota += $best; $cx = $best.x; $cy = $best.y
      $rest = @($rest | Where-Object { $_.id -ne $best.id })
    }

    # --- 2) refino 2-opt: elimina cruzamentos e idas-e-vindas do traçado ---
    $rota = Otimizar2opt $rota $q.x $q.y

    # --- 2b) agrupa por ambiente: cada sala e visitada UMA vez, na ordem em que
    #        apareceu no traçado otimizado (evita o eletroduto entrar e sair da
    #        mesma sala varias vezes atravessando a porta de ida e volta)
    $ordemAmb = @(); $porAmb = @{}
    foreach ($p in $rota) {
      if (-not $porAmb.ContainsKey($p.amb)) { $ordemAmb += $p.amb; $porAmb[$p.amb] = @() }
      $porAmb[$p.amb] += $p
    }
    $rota = @()
    foreach ($a in $ordemAmb) { $rota += $porAmb[$a] }

    # --- 3) traçado, desviando pelas aberturas quando muda de ambiente ---
    $px = MX $q.x; $py = MY $q.y; $ambAtual = $q.amb
    foreach ($p in $rota) {
      foreach ($w in (WaypointsEntre $ambAtual $p.amb)) {
        $wx = MX $w.x; $wy = MY $w.y
        Eletroduto $px $py $wx $wy $nfios $cor
        AcumComp $cid $px $py $wx $wy
        $px = $wx; $py = $wy
      }
      $nx = MX $p.x; $ny = MY $p.y
      Eletroduto $px $py $nx $ny $nfios $cor
      AcumComp $cid $px $py $nx $ny
      $px = $nx; $py = $ny; $ambAtual = $p.amb
    }
  }

  # ---------------- retornos interruptor -> luminaria ----------------
  C_Layer 'ELE-RETORNO'
  foreach ($s in $pt.interruptores) {
    if ($s.tipo -eq 'sensor') { continue }
    $cmds = if ($s.cmd.Length -gt 1) { $s.cmd.ToCharArray() } else { @($s.cmd) }
    foreach ($ch in $cmds) {
      $alvo = $pt.luminarias | Where-Object { $_.cmd -eq "$ch" } |
              Sort-Object { [math]::Pow([double]$_.x-[double]$s.x,2) + [math]::Pow([double]$_.y-[double]$s.y,2) } |
              Select-Object -First 1
      if ($alvo) { Eletroduto (MX $s.x) (MY $s.y) (MX $alvo.x) (MY $alvo.y) 2 '#9900aa' }
    }
  }

  # ---------------- simbolos ----------------
  C_Layer 'ELE-PONTO-LUZ'
  foreach ($l in $pt.luminarias) { SimLuz $l.x $l.y $l.circ $l.w $l.cmd $l.tipo (CorCirc $l.circ) }

  C_Layer 'ELE-TOMADA'
  foreach ($t in $pt.tomadas)       { SimTomada $t.x $t.y $t.circ $t.va $t.h (CorCirc $t.circ) }
  foreach ($t in $pt.tomadas_altas) { SimTomada $t.x $t.y $t.circ $t.va $t.h (CorCirc $t.circ) }

  C_Layer 'ELE-TUE'
  foreach ($t in $pt.tue) { SimTUE $t.x $t.y $t.circ $t.w (CorCirc $t.circ) }

  C_Layer 'ELE-INTERRUPTOR'
  foreach ($s in $pt.interruptores) { SimInterruptor $s.x $s.y $s.cmd $s.tipo }

  C_Layer 'ELE-MOTOR'
  foreach ($m in $pt.motores) {
    $r = if ($m.cv -gt 0) { "$($m.cv) CV" } else { "3 kW" }
    SimMotor $m.x $m.y $m.circ $r
  }

  C_Layer 'ELE-QUADRO'
  foreach ($q in $pt.quadros) { SimQuadro $q.x $q.y $q.larg $q.alt $q.id $q.tipo }

  # ---------------- cotas ----------------
  C_Layer 'COTAS'
  $yc = (MY 12.0) + 9
  C_Line (MX 0) $yc (MX 15) $yc '#cc0000' 0.25
  C_Line (MX 0) ($yc-1.6) (MX 0) ($yc+1.6) '#cc0000' 0.3
  C_Line (MX 15) ($yc-1.6) (MX 15) ($yc+1.6) '#cc0000' 0.3
  C_Text (MX 7.5) ($yc-1.3) '15,00' 2.6 'middle' '#cc0000' $true
  $xc = (MX 15.0) + 9
  C_Line $xc (MY 0) $xc (MY 12) '#cc0000' 0.25
  C_Line ($xc-1.6) (MY 0) ($xc+1.6) (MY 0) '#cc0000' 0.3
  C_Line ($xc-1.6) (MY 12) ($xc+1.6) (MY 12) '#cc0000' 0.3
  C_Text ($xc+1.3) (MY 6.0) '12,00' 2.6 'middle' '#cc0000' $true -90

  # norte
  C_Layer 'TEXTO-TITULO'
  $nx = (MX 15.0) + 9; $ny = (MY 0.0) - 12
  C_Circle $nx $ny 4.0 '#ffffff' '#000000' 0.3
  C_Poly @(@($nx,($ny-3.4)), @(($nx-1.8),($ny+2.4)), @($nx,($ny+0.9)), @(($nx+1.8),($ny+2.4))) '#000000' '#000000' 0.25 $true
  C_Text $nx ($ny-5.2) 'N' 2.6 'middle' '#000000' $true

  C_Text (MX 7.5) ((MY 12.0)+17.5) 'PLANTA BAIXA - INSTALACOES ELETRICAS' 4.2 'middle' '#000000' $true
  C_Text (MX 7.5) ((MY 12.0)+22.0) 'escala 1:50' 2.8 'middle' '#555555'
}
