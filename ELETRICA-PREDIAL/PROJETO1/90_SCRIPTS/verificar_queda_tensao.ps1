# Verificacao do criterio da QUEDA DE TENSAO (Mussoi 2024, §12, p. 43-45).
# Usa os comprimentos REAIS medidos no tracado dos eletrodutos da planta.
$ErrorActionPreference='Stop'
$raiz = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
. "$raiz\90_SCRIPTS\lib_canvas.ps1"
. "$raiz\90_SCRIPTS\lib_desenho.ps1"
. "$raiz\90_SCRIPTS\bloco_planta.ps1"

# roda o tracado so para medir os comprimentos
C_Novo
SetOrigemPlanta 62.0 22.0 20.0
DesenharPlanta $raiz
$comp = $script:CompCirc

$dados = & "$raiz\90_SCRIPTS\calc_circuitos.ps1" $raiz

# Tabela 17 (Mussoi p.44-45) - queda de tensao unitaria em V/A.km
# eletroduto de PVC = material NAO-MAGNETICO
$T17_mono_08 = @{ '1.5'=23.3; '2.5'=14.3; '4'=8.96; '6'=6.03; '10'=3.63; '16'=2.32; '25'=1.51; '35'=1.12; '50'=0.85 }
$T17_mono_10 = @{ '1.5'=27.6; '2.5'=16.9; '4'=10.6; '6'=7.07; '10'=4.23; '16'=2.68; '25'=1.71; '35'=1.25; '50'=0.94 }
$T17_tri_08  = @{ '1.5'=20.2; '2.5'=12.4; '4'=7.79; '6'=5.25; '10'=3.17; '16'=2.03; '25'=1.33; '35'=0.98; '50'=0.76 }
$T17_tri_10  = @{ '1.5'=23.9; '2.5'=14.7; '4'=9.15; '6'=6.14; '10'=3.67; '16'=2.33; '25'=1.49; '35'=1.09; '50'=0.82 }

$secoes = @(1.5,2.5,4,6,10,16,25,35,50)
$V = 220.0            # tensao de fase
$QTmax = 4.0          # % maximo em circuito terminal (Mussoi p.43)

$linhas = @()
$reprovados = 0
foreach ($d in $dados) {
  $L = if ($comp.ContainsKey($d.ID)) { [double]$comp[$d.ID] } else { 0.0 }
  # acrescimo de 15% para subidas/descidas de parede e sobras (pratica de projeto)
  $L = [math]::Round($L * 1.15, 1)
  if ($L -le 0) { continue }

  # QT admissivel do condutor, em V/A.km
  $QTadm = ($QTmax * $V) / (0.1 * $L * $d.IB)

  # tabela conforme n. de fases e fator de potencia
  $fp = [double]$d.cosfi
  $tab = if ($d.Fases -eq 3) { if ($fp -ge 0.9) { $T17_tri_10 } else { $T17_tri_08 } }
         else { if ($fp -ge 0.9) { $T17_mono_10 } else { $T17_mono_08 } }

  $chave = "$($d.Sadot)".Replace(',',' . '); $QTcond = [double]$tab[$chave]
  $ok = $QTcond -lt $QTadm

  # se reprovar, achar a secao minima que atende
  $secNec = $d.Sadot
  if (-not $ok) {
    foreach ($s in $secoes) { $ks = "$s".Replace(',',' . '); if ($tab.ContainsKey($ks) -and [double]$tab[$ks] -lt $QTadm) { $secNec = $s; break } }
    $reprovados++
  }
  # queda de tensao efetiva, em %
  $dv = ($QTcond * 0.1 * $L * $d.IB) / $V

  $linhas += [pscustomobject]@{
    ID=$d.ID; Desc=$d.Desc; L=$L; IB=$d.IB; Sadot=$d.Sadot
    QTadm=[math]::Round($QTadm,2); QTcond=$QTcond; DV=[math]::Round($dv,2)
    OK=$ok; SecNec=$secNec
  }
}

$sb = New-Object System.Text.StringBuilder
[void]$sb.AppendLine("# VERIFICACAO DA QUEDA DE TENSAO — circuitos terminais")
[void]$sb.AppendLine("")
[void]$sb.AppendLine("Metodo: Mussoi 2024, §12 (p. 43-45). `QT_adm = (QT%max · V) / (0,1 · L · I_B)` [V/A·km];")
[void]$sb.AppendLine("aprova se `QT_cond < QT_adm`, com QT_cond da Tabela 17 (eletroduto de PVC = nao-magnetico).")
[void]$sb.AppendLine("Limite adotado: **4 %** (circuito terminal). Tensao de fase: 220 V.")
[void]$sb.AppendLine("")
[void]$sb.AppendLine("Comprimentos `L` medidos no tracado real dos eletrodutos da planta, acrescidos de **15 %**")
[void]$sb.AppendLine("para subidas/descidas de parede e sobras de instalacao.")
[void]$sb.AppendLine("")
[void]$sb.AppendLine("| Circ. | Descricao | L (m) | I_B (A) | Secao | QT_adm (V/A·km) | QT_cond (V/A·km) | ΔV (%) | Situacao |")
[void]$sb.AppendLine("|---|---|--:|--:|--:|--:|--:|--:|:-:|")
foreach ($l in $linhas) {
  $sit = if ($l.OK) { "OK" } else { "REPROVA - usar $($l.SecNec) mm2" }
  [void]$sb.AppendLine("| **$($l.ID)** | $($l.Desc) | $($l.L) | $($l.IB) | $($l.Sadot) mm² | $($l.QTadm) | $($l.QTcond) | $($l.DV) | $sit |")
}
[void]$sb.AppendLine("")
if ($reprovados -eq 0) {
  [void]$sb.AppendLine("## RESULTADO: todos os $($linhas.Count) circuitos ATENDEM ao criterio da queda de tensao.")
  [void]$sb.AppendLine("A maior queda e de **$([math]::Round((($linhas | Measure-Object -Property DV -Maximum).Maximum),2)) %**, abaixo do limite de 4 %.")
  [void]$sb.AppendLine("As secoes definidas pelo criterio da capacidade de corrente permanecem validas.")
} else {
  [void]$sb.AppendLine("## RESULTADO: $reprovados circuito(s) REPROVARAM - ver coluna Situacao.")
}
$out = "$raiz\02_DIMENSIONAMENTO\queda_de_tensao.md"
[System.IO.File]::WriteAllText($out, $sb.ToString(), (New-Object System.Text.UTF8Encoding($false)))
$sb.ToString()
