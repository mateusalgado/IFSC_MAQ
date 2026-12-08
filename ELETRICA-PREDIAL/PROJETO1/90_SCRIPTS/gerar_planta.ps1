# Gera a PLANTA BAIXA ELETRICA isolada (para conferencia visual), escala 1:50.
$ErrorActionPreference='Stop'
$raiz = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
. "$raiz\90_SCRIPTS\lib_canvas.ps1"
. "$raiz\90_SCRIPTS\lib_canvas_pdf_dxf.ps1"
. "$raiz\90_SCRIPTS\lib_desenho.ps1"
. "$raiz\90_SCRIPTS\bloco_planta.ps1"

$LARG = 400.0; $ALT = 300.0
C_Novo
SetOrigemPlanta 45.0 22.0 20.0
DesenharPlanta $raiz

C_SalvarPNG "$raiz\03_DESENHO\_preview_planta.png" $LARG $ALT 160
C_SalvarSVG "$raiz\03_DESENHO\planta_eletrica.svg" $LARG $ALT
"OK - $(C_Count) primitivas"
