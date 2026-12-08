# Dimensiona todos os circuitos terminais pelo metodo do Mussoi (2024).
# Le 02_DIMENSIONAMENTO/circuitos.json e emite o Quadro de Cargas em markdown.
# ATENCAO: variaveis do PowerShell sao case-INSENSITIVE. Nao usar $s e $S no mesmo escopo.
$ErrorActionPreference='Stop'
$raiz = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$J = Get-Content "$raiz\02_DIMENSIONAMENTO\circuitos.json" -Raw -Encoding UTF8 | ConvertFrom-Json
$pr = $J.premissas

$secoes = @(1.5,2.5,4,6,10,16,25,35,50)
$disjCom = @(6,10,16,20,25,32,40,50,63,70,80,100,125)
# piso comercial de disjuntor por tipo de circuito
$piso = @{ 'ILUM'=10; 'TUG'=16; 'TUE'=10; 'MOTOR'=0; 'RESIST'=0 }

function Icap([double]$sec,[int]$nc) {
  $t = if ($nc -eq 2) { $J.tabela_corrente_B1.'2cond' } else { $J.tabela_corrente_B1.'3cond' }
  $v = $t.PSObject.Properties | Where-Object { [double]($_.Name) -eq $sec }
  if ($v) { [double]$v.Value } else { 0 }
}
function Has($obj,$nome) { $obj.PSObject.Properties.Name -contains $nome }

$linhas = @()
$totVA = 0.0; $totW = 0.0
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

  # (1) criterio da capacidade de corrente
  $secCap = 0.0
  foreach ($sec in $secoes) { if ((Icap $sec $nc) -gt $Iref) { $secCap = $sec; break } }
  $secAdot = [math]::Max($secCap, $smin)

  # (2) disjuntor: menor valor comercial >= max(Idim, piso do tipo)
  $pisoTipo = if (Has $c 'piso_disj') { [double]$c.piso_disj } else { [double]$piso[$c.tipo] }
  $alvo = [math]::Max($Idim, $pisoTipo)
  if (Has $c 'disj_min') { $alvo = [math]::Max($alvo, [double]$c.disj_min) }
  $In = 0
  foreach ($d in $disjCom) { if ($d -ge $alvo) { $In = $d; break } }

  # (3) se o disjuntor nao couber em Iz, aumentar a secao ate caber
  while ((( Icap $secAdot $nc) * $ft * $fa) -lt $In) {
    $prox = $secoes | Where-Object { $_ -gt $secAdot } | Select-Object -First 1
    if (-not $prox) { break }
    $secAdot = $prox
  }
  $Iz = (Icap $secAdot $nc) * $ft * $fa

  $curva = switch ($c.tipo) {
    'ILUM'   {'C'}
    'TUG'    {'C'}
    'MOTOR'  {'C'}
    'RESIST' {'B'}
    'TUE'    { if ([double]$c.cosfi -eq 1.0) {'B'} else {'C'} }
  }
  $pe = if ($secAdot -le 16) { $secAdot } elseif ($secAdot -le 35) { 16 } else { $secAdot/2 }
  $fios = if ($c.fases -eq 3) { "3F+PE" } else { "F+N+PE" }

  $totVA += $Sva; $totW += $Pw
  $linhas += [pscustomobject]@{
    ID=$c.id; Quadro=$c.quadro; Desc=$c.desc; Pts=$c.pontos
    VA=[math]::Round($Sva,0); W=[math]::Round($Pw,0); cosfi=$c.cosfi
    IB=[math]::Round($IB,2); Idim=[math]::Round($Idim,2); ft=$ft; fa=$fa
    Iref=[math]::Round($Iref,2); Smin=$smin; Sadot=$secAdot; Iz=[math]::Round($Iz,1)
    In=$In; Curva=$curva; PE=$pe; Fios=$fios
  }
}

$sb = New-Object System.Text.StringBuilder
[void]$sb.AppendLine("| Circ. | Quad. | Descrição | Pts | S (VA) | P (W) | cos φ | I_B (A) | I_dim (A) | f_t | f_a | I_ref (A) | S_mín | **S adot.** | I_Z (A) | **Disj.** | Curva | PE | Cond. |")
[void]$sb.AppendLine("|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|:-:|--:|---|")
foreach ($l in $linhas) {
  [void]$sb.AppendLine("| **$($l.ID)** | $($l.Quadro) | $($l.Desc) | $($l.Pts) | $($l.VA) | $($l.W) | $($l.cosfi) | $($l.IB) | $($l.Idim) | $($l.ft) | $($l.fa) | $($l.Iref) | $($l.Smin) | **$($l.Sadot) mm²** | $($l.Iz) | **$($l.In) A** | $($l.Curva) | $($l.PE) | $($l.Fios) |")
}
[void]$sb.AppendLine()
[void]$sb.AppendLine("**TOTAIS INSTALADOS:** S = **$([math]::Round($totVA,0)) VA** · P = **$([math]::Round($totW,0)) W** · **$($linhas.Count) circuitos terminais**")
[void]$sb.AppendLine()
[void]$sb.AppendLine("Por quadro:")
foreach ($q in @('QDT-E','QDT-P','CCM')) {
  $g = $linhas | Where-Object { $_.Quadro -eq $q }
  $qva = ($g | Measure-Object -Property VA -Sum).Sum
  $qw  = ($g | Measure-Object -Property W  -Sum).Sum
  [void]$sb.AppendLine("- **$q**: $($g.Count) circuitos · S = $qva VA · P = $qw W")
}
[void]$sb.AppendLine()
[void]$sb.AppendLine("### Verificação da condição I_B ≤ I_N ≤ I_Z (NBR-5410, 5.3.4)")
$falhas = @()
foreach ($l in $linhas) { if (-not ($l.IB -le $l.In -and $l.In -le $l.Iz)) { $falhas += "$($l.ID): I_B=$($l.IB) I_N=$($l.In) I_Z=$($l.Iz)" } }
if ($falhas.Count -eq 0) { [void]$sb.AppendLine("✔ Todos os $($linhas.Count) circuitos atendem I_B ≤ I_N ≤ I_Z.") }
else { foreach ($f in $falhas) { [void]$sb.AppendLine("✘ FALHA — $f") } }

$out = "$raiz\02_DIMENSIONAMENTO\quadro_de_cargas.md"
[System.IO.File]::WriteAllText($out, $sb.ToString(), (New-Object System.Text.UTF8Encoding($false)))
$sb.ToString()
