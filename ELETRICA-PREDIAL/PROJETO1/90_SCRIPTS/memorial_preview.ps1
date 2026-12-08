# Previa em PNG de paginas do memorial, para conferir a formatacao.
# Uso: memorial_preview.ps1 -Paginas 2,3,7 [-Dpi 150] [-Saida <dir>]
param(
  [int[]]$Paginas = @(2,3),
  [double]$Dpi = 150,
  [string]$Saida = ''
)
$ErrorActionPreference='Stop'
$base = Split-Path -Parent $MyInvocation.MyCommand.Path
$raiz = Split-Path -Parent $base
. "$base\lib_canvas.ps1"
. "$base\lib_canvas_pdf_dxf.ps1"
. "$PSScriptRoot/lib_math.ps1"
. "$base\md_para_pdf.ps1"
if (-not $Saida) { $Saida = $env:TEMP }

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
$capa = "PROJETO ELETRICO`nINDUSTRIAL BASICO"
$sub  = "Galpao industrial de pequeno porte`n15,00 x 12,00 m  -  180 m2`nFornecimento BT 220/380 V trifasico - TN-S"
[void](RenderizarMarkdown $vol1 "$env:TEMP\_toc.pdf" $capa $sub 'MATEUS SALGADO BARBOZA COSTA' '202110810789' '08/10/2026')
$toc = @($script:TOC | ForEach-Object { @{ n=$_.n; t=$_.t; p=$_.p } })
$nTocPag = [math]::Max(1, [math]::Ceiling($toc.Count / 42.0))
foreach ($e in $toc) { $e.p = [int]$e.p + $nTocPag }
$n = RenderizarMarkdown $vol1 "$env:TEMP\_previa.pdf" $capa $sub 'MATEUS SALGADO BARBOZA COSTA' '202110810789' '08/10/2026' $toc
"total de paginas: $n"
foreach ($p in $Paginas) {
  if ($p -lt 1 -or $p -gt $n) { "pagina $p fora do intervalo"; continue }
  $arq = Join-Path $Saida ("prev_p{0:D2}.png" -f $p)
  C_SalvarPNG $arq $script:PG_W $script:PG_H $Dpi $p
  "  $arq"
}
