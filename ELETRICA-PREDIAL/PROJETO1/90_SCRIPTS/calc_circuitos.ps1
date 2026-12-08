# Calcula todos os circuitos terminais e devolve os objetos ja dimensionados.
# Uso:  $dados = & calc_circuitos.ps1 <raiz>
param([string]$raiz)
$ErrorActionPreference='Stop'
$J = Get-Content "$raiz\02_DIMENSIONAMENTO\circuitos.json" -Raw -Encoding UTF8 | ConvertFrom-Json
$pr = $J.premissas

$secoes  = @(1.5,2.5,4,6,10,16,25,35,50)
$disjCom = @(6,10,16,20,25,32,40,50,63,70,80,100,125)
$piso    = @{ 'ILUM'=10; 'TUG'=16; 'TUE'=10; 'MOTOR'=0; 'RESIST'=0 }

# Tabela 21 (Mussoi p.49): bitola do eletroduto (mm) por secao x n. de condutores
$tab21 = @{
  '1.5' = @{2=16;3=16;4=16;5=16;6=16;7=16;8=20;9=20;10=20;12=25}
  '2.5' = @{2=16;3=16;4=16;5=20;6=20;7=20;8=20;9=25;10=25;12=25}
  '4'   = @{2=16;3=16;4=20;5=20;6=20;7=25;8=25;9=25;10=25;12=32}
  '6'   = @{2=16;3=20;4=20;5=25;6=25;7=25;8=25;9=32;10=32;12=32}
  '10'  = @{2=20;3=20;4=25;5=25;6=32;7=32;8=32;9=40;10=40;12=40}
  '16'  = @{2=20;3=25;4=25;5=32;6=32;7=40;8=40;9=40;10=40;12=50}
}
function Eletroduto21([double]$sec,[int]$ncond) {
  $k = if ($sec -eq [math]::Floor($sec)) { "$([int]$sec)" } else { "$sec".Replace(',','.') }
  if (-not $tab21.ContainsKey($k)) { return 50 }
  $t = $tab21[$k]
  $chaves = $t.Keys | Sort-Object
  foreach ($c in $chaves) { if ($ncond -le $c) { return [math]::Max($t[$c],20) } }
  return 50
}

# equilibrio de fases definido no memorial (Fase 2, item 4)
$fase = @{
  'E9'='R';'E1'='R';'E3'='R';'E12'='R'
  'E11'='S';'E7'='S';'E5'='S';'E2'='S'
  'E10'='T';'E8'='T';'E4'='T';'E6'='T';'E13'='T'
  'P3'='R';'P4'='S';'P1'='T';'P2'='T';'P5'='T'
}

function Has($o,$n) { $o.PSObject.Properties.Name -contains $n }
function Icap([double]$sec,[int]$nc) {
  $t = if ($nc -eq 2) { $J.tabela_corrente_B1.'2cond' } else { $J.tabela_corrente_B1.'3cond' }
  $v = $t.PSObject.Properties | Where-Object { [double]($_.Name) -eq $sec }
  if ($v) { [double]$v.Value } else { 0 }
}

$out = @()
foreach ($c in $J.circuitos) {
  $Sva = [double]$c.S
  $Pw  = $Sva * [double]$c.cosfi
  $nc  = if ($c.fases -eq 3) { 3 } else { 2 }
  $IB  = $Sva / ($c.fases * $pr.V_fase)
  $k   = if (Has $c 'k_motor') { [double]$c.k_motor } else { 1.0 }
  $Idim = $IB * $k
  $ft = if ($c.zona -eq 'producao') { [double]$pr.ft_producao } else { [double]$pr.ft_escritorio }
  $fa = [double]$pr.fa_terminal
  $Iref = $Idim / ($ft * $fa)

  $smin = switch ($c.tipo) { 'ILUM' {1.5} default {2.5} }
  if (Has $c 's_min') { $smin = [math]::Max($smin, [double]$c.s_min) }

  $secCap = 0.0
  foreach ($s in $secoes) { if ((Icap $s $nc) -gt $Iref) { $secCap = $s; break } }
  $secAdot = [math]::Max($secCap, $smin)

  $pisoTipo = if (Has $c 'piso_disj') { [double]$c.piso_disj } else { [double]$piso[$c.tipo] }
  $alvo = [math]::Max($Idim, $pisoTipo)
  $In = 0
  foreach ($d in $disjCom) { if ($d -ge $alvo) { $In = $d; break } }

  while (((Icap $secAdot $nc) * $ft * $fa) -lt $In) {
    $prox = $secoes | Where-Object { $_ -gt $secAdot } | Select-Object -First 1
    if (-not $prox) { break }
    $secAdot = $prox
  }
  $Iz = (Icap $secAdot $nc) * $ft * $fa

  $curva = switch ($c.tipo) {
    'ILUM' {'C'} 'TUG' {'C'} 'MOTOR' {'C'} 'RESIST' {'B'}
    'TUE' { if ([double]$c.cosfi -eq 1.0) {'B'} else {'C'} }
  }
  $pe = if ($secAdot -le 16) { $secAdot } elseif ($secAdot -le 35) { 16 } else { $secAdot/2 }
  $nfios = if ($c.fases -eq 3) { 4 } else { 3 }
  $fios  = if ($c.fases -eq 3) { '3F+PE' } else { 'F+N+PE' }
  # eletroduto considerando o agrupamento adotado de 3 circuitos por eletroduto
  $eletr = Eletroduto21 $secAdot ($nfios * 3)
  $fs = if ($c.fases -eq 3) { 'RST' } elseif ($fase.ContainsKey($c.id)) { $fase[$c.id] } else { '-' }

  $out += [pscustomobject]@{
    ID=$c.id; Quadro=$c.quadro; Desc=$c.desc; Pts=$c.pontos; Tipo=$c.tipo; Fases=$c.fases
    VA=[math]::Round($Sva,0); W=[math]::Round($Pw,0); cosfi=$c.cosfi
    IB=[math]::Round($IB,2); Idim=[math]::Round($Idim,2); ft=$ft; fa=$fa
    Iref=[math]::Round($Iref,2); Smin=$smin; Sadot=$secAdot; Iz=[math]::Round($Iz,1)
    In=$In; Curva=$curva; PE=$pe; Fios=$fios; Eletroduto=$eletr; Fase=$fs
  }
}
return $out
