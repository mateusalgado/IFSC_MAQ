# Gera os STLs e as imagens de previa da torre e da IHM.
# Requer OpenSCAD (winget install OpenSCAD.OpenSCAD).
param([string]$OpenScad = "C:\Program Files\OpenSCAD\openscad.com", [string[]]$Somente = @())

$ErrorActionPreference = "Stop"
$PSNativeCommandArgumentPassing = "Legacy" # quoting do OpenSCAD, tambem no PowerShell 7
$dir = Split-Path -Parent $MyInvocation.MyCommand.Path
$scad = Join-Path $dir "elevador.scad"
New-Item -ItemType Directory -Force (Join-Path $dir "stl"), (Join-Path $dir "img") | Out-Null

$pecas = "gabarito", "base", "segmento", "emenda", "cabeca", "cabine", "porta", "grampo", "tambor",
         "ihm_fundo", "ihm_parede_frente", "ihm_parede_tras", "ihm_parede_esq", "ihm_parede_dir",
         "ihm_tampa", "anel_parada", "ponteiro"
if ($Somente.Count) { $pecas = $pecas | Where-Object { $_ -in $Somente } }
foreach ($p in $pecas) {
    Write-Host "STL: $p"
    & $OpenScad -o (Join-Path $dir "stl\$p.stl") -D ('part=\"{0}\"' -f $p) $scad
    if ($LASTEXITCODE -ne 0) { throw "Falha ao gerar $p" }
    & $OpenScad -o (Join-Path $dir "img\$p.png") -D ('part=\"{0}\"' -f $p) --imgsize=900,700 --viewall --autocenter --colorscheme=Tomorrow $scad
    if ($LASTEXITCODE -ne 0) { throw "Falha na imagem de $p" }
}

Write-Host "Imagem: montagem"
$m = 'part=\"montagem\"'
& $OpenScad -o (Join-Path $dir "img\montagem.png") -D $m --imgsize=1400,1100 --camera=-90,-30,170,62,0,25,1150 --colorscheme=Tomorrow $scad
& $OpenScad -o (Join-Path $dir "img\montagem_fundo.png") -D $m --imgsize=1400,1100 --camera=-90,-30,170,62,0,150,1150 --colorscheme=Tomorrow $scad
& $OpenScad -o (Join-Path $dir "img\cabeca_detalhe.png") -D $m --imgsize=1100,800 --camera=0,-30,370,105,0,35,430 --colorscheme=Tomorrow $scad
& $OpenScad -o (Join-Path $dir "img\porta_aberta.png") -D $m --imgsize=1100,800 --camera=5,-60,190,65,0,325,460 --colorscheme=Tomorrow $scad
& $OpenScad -o (Join-Path $dir "img\porta_fechada.png") -D $m -D "porta_aberta=false" --imgsize=1100,800 --camera=5,-60,190,65,0,325,460 --colorscheme=Tomorrow $scad
& $OpenScad -o (Join-Path $dir "img\ihm.png") -D 'part=\"ihm_montagem\"' --imgsize=1200,900 --camera=0,0,25,35,0,0,420 --colorscheme=Tomorrow (Join-Path $dir "ihm.scad")
& $OpenScad -o (Join-Path $dir "img\indicador.png") -D 'part=\"indicador\"' --imgsize=1200,900 --viewall --autocenter --camera=0,0,0,60,0,25,400 --colorscheme=Tomorrow $scad
