# Gera o MEMORIAL COMPLETO em PDF (teoria + calculos), a partir dos .md do projeto.
param([switch]$ApenasMemorial)
$ErrorActionPreference='Stop'
$raiz = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
. "$raiz\90_SCRIPTS\lib_canvas.ps1"
. "$raiz\90_SCRIPTS\lib_canvas_pdf_dxf.ps1"
. "$PSScriptRoot/lib_math.ps1"
. "$raiz\90_SCRIPTS\md_para_pdf.ps1"

# ---------- VOLUME 1: memorial de calculo (o que o professor corrige) ----------
$vol1 = @(
  "$raiz\00_BASE\RESUMO.md",
  "$raiz\00_BASE\PREMISSAS.md",
  "$raiz\00_BASE\GEOMETRIA.md",
  "$raiz\02_DIMENSIONAMENTO\LEVANTAMENTO_PRELIMINAR.md",
  "$raiz\02_DIMENSIONAMENTO\MEMORIAL_FASE2.md",
  "$raiz\02_DIMENSIONAMENTO\quadro_de_cargas.md",
  "$raiz\02_DIMENSIONAMENTO\queda_de_tensao.md",
  "$raiz\00_BASE\REFERENCIAS.md"
)
$ALUNO = 'MATEUS SALGADO BARBOZA COSTA'
$MATR  = '202110810789'
$DATA  = '08/10/2026'

$capa = "PROJETO ELETRICO`nINDUSTRIAL BASICO"
$sub  = "Galpao industrial de pequeno porte`n15,00 x 12,00 m  -  180 m2`nFornecimento BT 220/380 V trifasico - TN-S"

# 1a passagem: so para saber em que pagina cai cada titulo
[void](RenderizarMarkdown $vol1 "$env:TEMP\_toc.pdf" $capa $sub $ALUNO $MATR $DATA $null $true)
$toc = @($script:TOC | ForEach-Object { @{ n=$_.n; t=$_.t; p=$_.p } })
# O numero de paginas do sumario depende da altura real de cada nivel.
$nTocPag = 1
$yToc = $script:M_SUP + 13.0
foreach ($e in $toc) {
  $tam = switch ([int]$e.n) { 1 {3.2} 2 {2.8} default {2.5} }
  $lh = $tam * 1.45
  if (($yToc + $lh) -gt ($script:PG_H - $script:M_INF)) {
    $nTocPag++
    $yToc = $script:M_SUP
  }
  $yToc += $lh
}
foreach ($e in $toc) { $e.p = [int]$e.p + $nTocPag }

# 2a passagem: ja com o sumario e as paginas corrigidas
$n1 = RenderizarMarkdown $vol1 "$raiz\MEMORIAL_DE_CALCULO.pdf" $capa $sub $ALUNO $MATR $DATA $toc $true
"MEMORIAL_DE_CALCULO.pdf ....... $n1 paginas"
if ($ApenasMemorial) { return }

# ---------- VOLUME 2: fundamentacao teorica (a metodologia levantada) ----------
$vol2 = @(
  "$raiz\01_METODO\A1_CARGAS.md",
  "$raiz\01_METODO\A2_CONDUTORES.md",
  "$raiz\01_METODO\A3_PROTECAO.md",
  "$raiz\01_METODO\A4_INDUSTRIAL.md",
  "$raiz\01_METODO\A5_PADRAO_ENTRADA.md",
  "$raiz\01_METODO\A6_DESENHO.md"
)
$n2 = RenderizarMarkdown $vol2 "$raiz\FUNDAMENTACAO_TEORICA.pdf" `
      "FUNDAMENTACAO`nTEORICA" `
      "Metodologia de projeto extraida da apostila`ndo Prof. Mussoi, da NBR-5410 e da norma Celesc`ncom a pagina de origem citada em cada criterio" `
      $ALUNO $MATR $DATA
"FUNDAMENTACAO_TEORICA.pdf ..... $n2 paginas"
