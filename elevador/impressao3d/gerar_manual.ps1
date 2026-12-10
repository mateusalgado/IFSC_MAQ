# Gera as imagens do manual de montagem (img/manual/passo_NN.png).
# Requer OpenSCAD (winget install OpenSCAD.OpenSCAD).
param([string]$OpenScad = "C:\Program Files\OpenSCAD\openscad.com")

$ErrorActionPreference = "Stop"
$PSNativeCommandArgumentPassing = "Legacy" # quoting do OpenSCAD, tambem no PowerShell 7
$dir = Split-Path -Parent $MyInvocation.MyCommand.Path
$scad = Join-Path $dir "elevador.scad"
$out = Join-Path $dir "img\manual"
New-Item -ItemType Directory -Force $out | Out-Null

# passo = camera (centro x,y,z, rotacao x,y,z, distancia)
$cameras = [ordered]@{
    "0" = "0,0,25,55,0,25,560"
    "1" = "-100,-25,20,55,0,25,820"
    "2" = "-30,-20,130,62,0,25,900"
    "3" = "0,10,250,68,0,160,1350"
    "4" = "0,-20,210,70,0,25,1150"
    "5" = "15,-30,100,60,0,300,600"
    "6" = "0,-40,160,65,0,25,980"
    "7" = "0,-55,-10,115,0,30,420"
    "8" = "0,-10,385,62,0,25,620"
    "9" = "-30,-30,200,65,0,25,1080"
    "10" = "45,-20,180,75,0,40,420"
    "11" = "-125,-25,70,55,0,25,820"
    "12" = "0,0,-5,65,0,20,440"
}

foreach ($p in $cameras.Keys) {
    $png = Join-Path $out ("passo_{0:D2}.png" -f [int]$p)
    Write-Host "Passo $p"
    & $OpenScad -o $png -D 'part=\"manual\"' -D "passo=$p" "--camera=$($cameras[$p])" --imgsize=1200,900 --colorscheme=Tomorrow $scad
    if ($LASTEXITCODE -ne 0) { throw "Falha no passo $p" }
}
