# ============================================================================
# ROTEAMENTO GEOMETRICO DO ELETRODUTO
#
# O roteamento antigo decidia o desvio pelo NOME do ambiente de cada ponto.
# Isso falhava em dois casos: trechos dentro do mesmo ambiente em "L" (a
# Circulacao) e pontos cujo rotulo de ambiente nao corresponde ao lado da
# parede em que estao. O resultado eram eletrodutos atravessando alvenaria.
#
# Aqui o teste e geometrico: cada parede e um retangulo obstaculo e o trecho
# so e aceito se nao cortar nenhum deles. Quando corta, procura-se o menor
# caminho pelos portais (vaos de porta reais da planta) com Dijkstra.
#
# Unidades: METROS, no mesmo referencial de arquitetura.json.
# ============================================================================

$script:MUROS = @()

# Carrega os obstaculos. As paredes entram recuadas de FOLGA em cada face
# porque tomadas e interruptores ficam exatamente sobre o parametro da parede:
# sem o recuo, o proprio ponto seria considerado dentro do obstaculo.
function RotaCarregarMuros($arq, [double]$folga = 0.02) {
  $script:MUROS = @()
  $listas = @()
  if ($arq.paredes)          { $listas += ,@($arq.paredes) }
  if ($arq.divisorias_leves) { $listas += ,@($arq.divisorias_leves) }
  foreach ($lista in $listas) {
    foreach ($p in $lista) {
      $ax = [math]::Min([double]$p.x1, [double]$p.x2) + $folga
      $ay = [math]::Min([double]$p.y1, [double]$p.y2) + $folga
      $bx = [math]::Max([double]$p.x1, [double]$p.x2) - $folga
      $by = [math]::Max([double]$p.y1, [double]$p.y2) - $folga
      if ($bx -le $ax -or $by -le $ay) { continue }   # parede fina demais
      $script:MUROS += ,@{ x1=$ax; y1=$ay; x2=$bx; y2=$by }
    }
  }
  return $script:MUROS.Count
}

# Liang-Barsky: o segmento A-B corta o retangulo?
function _RotaCorta([double]$ax,[double]$ay,[double]$bx,[double]$by,$ret) {
  $t0 = 0.0; $t1 = 1.0
  $dx = $bx - $ax; $dy = $by - $ay
  $pp = @( (-$dx), ($dx), (-$dy), ($dy) )
  $qq = @( ($ax - $ret.x1), ($ret.x2 - $ax), ($ay - $ret.y1), ($ret.y2 - $ay) )
  for ($i = 0; $i -lt 4; $i++) {
    $pi = [double]$pp[$i]; $qi = [double]$qq[$i]
    if ([math]::Abs($pi) -lt 1e-12) {
      if ($qi -lt 0) { return $false }        # paralelo e fora da faixa
    } else {
      $rr = $qi / $pi
      if ($pi -lt 0) { if ($rr -gt $t1) { return $false }; if ($rr -gt $t0) { $t0 = $rr } }
      else           { if ($rr -lt $t0) { return $false }; if ($rr -lt $t1) { $t1 = $rr } }
    }
  }
  return $true
}

# Ha visada livre de A ate B (nenhuma parede no caminho)?
function RotaLivre([double]$ax,[double]$ay,[double]$bx,[double]$by) {
  foreach ($ret in $script:MUROS) {
    if (_RotaCorta $ax $ay $bx $by $ret) { return $false }
  }
  return $true
}

function _RotaDist([double]$ax,[double]$ay,[double]$bx,[double]$by) {
  return [math]::Sqrt(([math]::Pow($bx-$ax,2)) + ([math]::Pow($by-$ay,2)))
}

# Grafo de visibilidade entre os portais, montado uma vez.
$script:PORT_ADJ = $null
function RotaMontarGrafo() {
  $n = $script:Portais.Count
  $adj = New-Object 'object[]' $n
  for ($i = 0; $i -lt $n; $i++) {
    $viz = @()
    for ($j = 0; $j -lt $n; $j++) {
      if ($i -eq $j) { continue }
      $pi = $script:Portais[$i]; $pj = $script:Portais[$j]
      if (RotaLivre ([double]$pi.x) ([double]$pi.y) ([double]$pj.x) ([double]$pj.y)) {
        $viz += ,@( $j, (_RotaDist ([double]$pi.x) ([double]$pi.y) ([double]$pj.x) ([double]$pj.y)) )
      }
    }
    $adj[$i] = $viz
  }
  $script:PORT_ADJ = $adj
}

# ---------------------------------------------------------------------------
# Lista de pontos intermediarios (em metros) para ir de A ate B sem cortar
# parede. Devolve lista vazia quando a visada ja e direta.
# ---------------------------------------------------------------------------
function RotaWaypoints([double]$ax,[double]$ay,[double]$bx,[double]$by,[double]$desvio=0.0) {
  if (RotaLivre $ax $ay $bx $by) { return ,@() }
  if ($null -eq $script:PORT_ADJ) { RotaMontarGrafo }

  $n = $script:Portais.Count
  $INF = [double]::MaxValue

  # Dijkstra com a origem como no 'n' e o destino avaliado no relaxamento.
  $dist = New-Object 'double[]' $n
  $ante = New-Object 'int[]'    $n
  $fech = New-Object 'bool[]'   $n
  for ($i = 0; $i -lt $n; $i++) {
    $pi = $script:Portais[$i]
    $ante[$i] = -1
    if (RotaLivre $ax $ay ([double]$pi.x) ([double]$pi.y)) {
      $dist[$i] = _RotaDist $ax $ay ([double]$pi.x) ([double]$pi.y)
    } else { $dist[$i] = $INF }
  }

  for ($passo = 0; $passo -lt $n; $passo++) {
    $u = -1; $melhor = $INF
    for ($i = 0; $i -lt $n; $i++) {
      if ((-not $fech[$i]) -and $dist[$i] -lt $melhor) { $melhor = $dist[$i]; $u = $i }
    }
    if ($u -lt 0) { break }
    $fech[$u] = $true
    foreach ($par in $script:PORT_ADJ[$u]) {
      $v = [int]$par[0]; $peso = [double]$par[1]
      $cand = $dist[$u] + $peso
      if ($cand -lt $dist[$v]) { $dist[$v] = $cand; $ante[$v] = $u }
    }
  }

  # escolhe o portal final: o que ve o destino e minimiza o custo total
  $fim = -1; $custoFim = $INF
  for ($i = 0; $i -lt $n; $i++) {
    if ($dist[$i] -ge $INF) { continue }
    $pi = $script:Portais[$i]
    if (-not (RotaLivre ([double]$pi.x) ([double]$pi.y) $bx $by)) { continue }
    $tot = $dist[$i] + (_RotaDist ([double]$pi.x) ([double]$pi.y) $bx $by)
    if ($tot -lt $custoFim) { $custoFim = $tot; $fim = $i }
  }
  if ($fim -lt 0) { return ,@() }   # sem rota conhecida: mantem o traco direto

  $pilha = @()
  $cur = $fim
  while ($cur -ge 0) { $pilha = ,$cur + $pilha; $cur = $ante[$cur] }
  # Varios circuitos passam pela MESMA porta. Sem desvio, todos os arcos se
  # encontram num unico ponto e viram uma estrela ilegivel. Cada circuito
  # recebe um deslocamento lateral proprio dentro do vao; o desvio so e
  # aceito se a visada continuar livre dos dois lados.
  $saida = @()
  $prevx = $ax; $prevy = $ay
  for ($k = 0; $k -lt $pilha.Count; $k++) {
    $pp = $script:Portais[$pilha[$k]]
    $wx = [double]$pp.x; $wy = [double]$pp.y
    if ([math]::Abs($desvio) -gt 0.001) {
      $nxt = if ($k -lt $pilha.Count-1) { $script:Portais[$pilha[$k+1]] } else { [pscustomobject]@{x=$bx;y=$by} }
      $vx = [double]$nxt.x - $prevx; $vy = [double]$nxt.y - $prevy
      $vl = [math]::Sqrt(($vx*$vx) + ($vy*$vy))
      if ($vl -gt 0.01) {
        $cx2 = $wx - ($vy/$vl)*$desvio
        $cy2 = $wy + ($vx/$vl)*$desvio
        if ((RotaLivre $prevx $prevy $cx2 $cy2) -and (RotaLivre $cx2 $cy2 ([double]$nxt.x) ([double]$nxt.y))) {
          $wx = $cx2; $wy = $cy2
        }
      }
    }
    $saida += [pscustomobject]@{ x = $wx; y = $wy }
    $prevx = $wx; $prevy = $wy
  }
  return ,@($saida)
}

# ---------------------------------------------------------------------------
# Curvatura util para um trecho: o bojo do arco nao pode cair dentro de parede.
# Testa o lado pedido, o lado oposto e flechas menores; devolve 0 (reta) se
# nenhuma servir. Entrada e saida em METROS.
# ---------------------------------------------------------------------------
function RotaCurvatura([double]$ax,[double]$ay,[double]$bx,[double]$by,[double]$curv) {
  $dx = $bx-$ax; $dy = $by-$ay
  $L  = [math]::Sqrt(($dx*$dx) + ($dy*$dy))
  if ($L -lt 0.02) { return 0.0 }
  $ux = $dx/$L; $uy = $dy/$L
  $mx = ($ax+$bx)/2.0; $my = ($ay+$by)/2.0
  $base = [math]::Abs($curv)
  $sinal = if ($curv -lt 0) { -1.0 } else { 1.0 }
  $tentativas = @( ($sinal*$base), (-$sinal*$base), ($sinal*$base*0.5), (-$sinal*$base*0.5) )
  foreach ($cv in $tentativas) {
    # 5,2 mm de papel convertidos para metros pela escala de plotagem
    $s = [math]::Min(([math]::Abs($cv) * $L), (0.0036*$script:ESCPLOT))
    if ($s -lt 0.006) { $s = 0.006 }
    $nx = -$uy; $ny = $ux
    if ($cv -lt 0) { $nx = $uy; $ny = -$ux }
    # amostra o arco por uma parabola de mesma flecha e confere trecho a
    # trecho: testar so o ponto do bojo deixaria passar arcos cujo CORPO
    # raspa a alvenaria, que era o que aparecia ao longo da parede norte.
    $amostras = @()
    for ($k = 0; $k -le 8; $k++) {
      $tt = $k / 8.0
      $fl = 4.0 * $tt * (1.0 - $tt)
      $amostras += ,@( ($ax + $dx*$tt + $nx*$s*$fl), ($ay + $dy*$tt + $ny*$s*$fl) )
    }
    $ok = $true
    for ($k = 0; $k -lt $amostras.Count-1; $k++) {
      $p0 = $amostras[$k]; $p1 = $amostras[$k+1]
      if (-not (RotaLivre ([double]$p0[0]) ([double]$p0[1]) ([double]$p1[0]) ([double]$p1[1]))) { $ok = $false; break }
    }
    if ($ok) { return $cv }
  }
  return 0.0
}
# ---------------------------------------------------------------------------
# DISTANCIA REAL (pelo caminho que o eletroduto de fato percorre)
#
# O 2-opt original media distancia em LINHA RETA. Com isso ele considerava
# barato pular de um ambiente para o vizinho "por cima" da parede e voltar
# depois, o que na planta vira um amontoado de arcos cruzando o mesmo vao.
# Medindo pelo percurso real — e cobrando um pedagio por porta atravessada —
# o otimizador passa a esgotar uma sala antes de ir para a proxima.
# ---------------------------------------------------------------------------
$script:__distCache = @{}
$script:PEDAGIO_PORTA = 2.5    # metros equivalentes por porta atravessada

function RotaDistReal([double]$ax,[double]$ay,[double]$bx,[double]$by) {
  $k = "$ax;$ay;$bx;$by"
  if ($script:__distCache.ContainsKey($k)) { return [double]$script:__distCache[$k] }
  # sem @() em volta: RotaWaypoints ja devolve a lista embrulhada com ,@() e
  # um @() extra aninharia o array mais um nivel
  $wps = RotaWaypoints $ax $ay $bx $by
  $tot = 0.0; $px = $ax; $py = $ay; $nPort = 0
  foreach ($w in $wps) {
    $tot += _RotaDist $px $py ([double]$w.x) ([double]$w.y)
    $px = [double]$w.x; $py = [double]$w.y; $nPort++
  }
  $tot += _RotaDist $px $py $bx $by
  $tot += $script:PEDAGIO_PORTA * $nPort
  $script:__distCache[$k] = $tot
  return $tot
}

# Vizinho mais proximo + 2-opt, ambos sobre a distancia real.
function RotaOrdenar($pontos, [double]$qx, [double]$qy) {
  $rest = @($pontos)
  $cx = $qx; $cy = $qy
  $r = @()
  while ($rest.Count -gt 0) {
    $melhor = $null; $bd = [double]::MaxValue
    foreach ($p in $rest) {
      $dd = RotaDistReal $cx $cy ([double]$p.x) ([double]$p.y)
      if ($dd -lt $bd) { $bd = $dd; $melhor = $p }
    }
    $r += $melhor; $cx = [double]$melhor.x; $cy = [double]$melhor.y
    $rest = @($rest | Where-Object { $_.id -ne $melhor.id })
  }

  $n = $r.Count
  if ($n -lt 3) { return ,@($r) }
  $custo = {
    param($arr)
    $c = RotaDistReal $qx $qy ([double]$arr[0].x) ([double]$arr[0].y)
    for ($i = 0; $i -lt $arr.Count-1; $i++) {
      $c += RotaDistReal ([double]$arr[$i].x) ([double]$arr[$i].y) ([double]$arr[$i+1].x) ([double]$arr[$i+1].y)
    }
    return $c
  }
  $melhorCusto = & $custo $r
  $mudou = $true; $voltas = 0
  while ($mudou -and $voltas -lt 30) {
    $mudou = $false; $voltas++
    for ($i = 0; $i -lt $n-1; $i++) {
      for ($j = $i+1; $j -lt $n; $j++) {
        $novo = New-Object 'object[]' $n
        for ($k = 0; $k -lt $i; $k++)    { $novo[$k] = $r[$k] }
        for ($k = $i; $k -le $j; $k++)   { $novo[$k] = $r[$j-($k-$i)] }
        for ($k = $j+1; $k -lt $n; $k++) { $novo[$k] = $r[$k] }
        $c = & $custo $novo
        if ($c -lt $melhorCusto - 0.001) { $r = $novo; $melhorCusto = $c; $mudou = $true }
      }
    }
  }
  return ,@($r)
}
# ---------------------------------------------------------------------------
# ORIENTACAO DA TOMADA
# A base do simbolo fica sobre a parede e o apice aponta para o ambiente. Em
# vez de uma lista de coordenadas (que estava invertida em quatro faces), o
# lado e deduzido da parede mais proxima: o simbolo abre para FORA dela.
# Devolve a rotacao em graus, no referencial do MODELO (Y para cima).
# ---------------------------------------------------------------------------
$script:MUROS_CRUS = @()
function RotCarregarParedes($arq) {
  $script:MUROS_CRUS = @()
  foreach ($lista in @($arq.paredes, $arq.divisorias_leves)) {
    foreach ($p in $lista) {
      if (-not $p) { continue }
      $script:MUROS_CRUS += ,@{
        x1=[math]::Min([double]$p.x1,[double]$p.x2); y1=[math]::Min([double]$p.y1,[double]$p.y2)
        x2=[math]::Max([double]$p.x1,[double]$p.x2); y2=[math]::Max([double]$p.y1,[double]$p.y2)
      }
    }
  }
  return $script:MUROS_CRUS.Count
}

function RotTomada([double]$x,[double]$y,[double]$tol=0.12) {
  $melhor = $null; $bd = [double]::MaxValue; $lado = ''
  foreach ($r in $script:MUROS_CRUS) {
    # distancia a cada face, so quando o ponto esta dentro da extensao da face
    if ($x -ge ($r.x1 - $tol) -and $x -le ($r.x2 + $tol)) {
      $d1 = [math]::Abs($y - $r.y1); if ($d1 -lt $bd) { $bd=$d1; $melhor=$r; $lado='N' }   # face norte
      $d2 = [math]::Abs($y - $r.y2); if ($d2 -lt $bd) { $bd=$d2; $melhor=$r; $lado='S' }   # face sul
    }
    if ($y -ge ($r.y1 - $tol) -and $y -le ($r.y2 + $tol)) {
      $d3 = [math]::Abs($x - $r.x1); if ($d3 -lt $bd) { $bd=$d3; $melhor=$r; $lado='O' }   # face oeste
      $d4 = [math]::Abs($x - $r.x2); if ($d4 -lt $bd) { $bd=$d4; $melhor=$r; $lado='L' }   # face leste
    }
  }
  if ($null -eq $melhor -or $bd -gt 0.35) {
    # longe de qualquer parede: abre para o interior da edificacao
    if ($y -lt 6.0) { return 180.0 } else { return 0.0 }
  }
  # o ambiente fica do lado de FORA da parede; em metros Y cresce para o SUL,
  # e o modelo inverte Y — por isso face norte abre para o modelo +Y (rot 0).
  switch ($lado) {
    'N' { return 0.0 }      # ambiente ao norte  -> modelo +Y
    'S' { return 180.0 }    # ambiente ao sul    -> modelo -Y
    'O' { return 90.0 }     # ambiente a oeste   -> modelo -X
    'L' { return 270.0 }    # ambiente a leste   -> modelo +X
  }
  return 0.0
}
# ---------------------------------------------------------------------------
# ENCOSTO NA PAREDE
# Quadro e interruptor sao montados NA parede: o simbolo tem de tocar a face,
# nao flutuar dentro do ambiente. Projeta o ponto sobre a face mais proxima e
# recua para dentro do ambiente o necessario para o simbolo encostar.
# recuoPapel = meia-altura do bloco, em mm de PAPEL.
# Entrada e saida em METROS.
# ---------------------------------------------------------------------------
function SnapParede([double]$x,[double]$y,[double]$recuoPapel,[double]$escPlot,[double]$tol=0.9) {
  $melhor=$null; $bd=[double]::MaxValue; $lado=''
  foreach ($r in $script:MUROS_CRUS) {
    if ($x -ge ($r.x1-$tol) -and $x -le ($r.x2+$tol)) {
      $d1=[math]::Abs($y-$r.y1); if($d1 -lt $bd){$bd=$d1;$melhor=$r;$lado='N'}
      $d2=[math]::Abs($y-$r.y2); if($d2 -lt $bd){$bd=$d2;$melhor=$r;$lado='S'}
    }
    if ($y -ge ($r.y1-$tol) -and $y -le ($r.y2+$tol)) {
      $d3=[math]::Abs($x-$r.x1); if($d3 -lt $bd){$bd=$d3;$melhor=$r;$lado='O'}
      $d4=[math]::Abs($x-$r.x2); if($d4 -lt $bd){$bd=$d4;$melhor=$r;$lado='L'}
    }
  }
  if ($null -eq $melhor -or $bd -gt $tol) { return [pscustomobject]@{ x=$x; y=$y; preso=$false } }
  $rec = $recuoPapel * $escPlot / 1000.0     # mm de papel -> metros na planta
  switch ($lado) {
    'N' { return [pscustomobject]@{ x=$x; y=($melhor.y1 - $rec); preso=$true } }
    'S' { return [pscustomobject]@{ x=$x; y=($melhor.y2 + $rec); preso=$true } }
    'O' { return [pscustomobject]@{ x=($melhor.x1 - $rec); y=$y; preso=$true } }
    'L' { return [pscustomobject]@{ x=($melhor.x2 + $rec); y=$y; preso=$true } }
  }
  return [pscustomobject]@{ x=$x; y=$y; preso=$false }
}