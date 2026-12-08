# PRANCHA A2 COMPLETA — gera PNG (conferencia), SVG, PDF vetorial e DXF (CAD).
$ErrorActionPreference='Stop'
$raiz = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
. "$raiz\90_SCRIPTS\lib_canvas.ps1"
. "$raiz\90_SCRIPTS\lib_canvas_pdf_dxf.ps1"
. "$raiz\90_SCRIPTS\lib_desenho.ps1"
. "$raiz\90_SCRIPTS\bloco_planta.ps1"
. "$raiz\90_SCRIPTS\blocos_prancha.ps1"

# ---- folha A2 deitada ----
$W = 594.0; $H = 420.0

C_Novo
Moldura $W $H

# ---- A1: PLANTA BAIXA ELETRICA (esc. 1:50) ----
# area do bloco: x 25..400, y 7..292 ; planta util 300x240 mm
SetOrigemPlanta 62.0 22.0 20.0
DesenharPlanta $raiz

# ---- B1: QUADRO DOS CIRCUITOS TERMINAIS ----
BlocoQuadroCargas $raiz 404 7 183 226

# ---- B2: UNIFILAR DOS QUADROS TERMINAIS E CCM ----
BlocoUnifilarQuadros $raiz 404 236 183 120

# ---- B3: ROTULO (canto inferior direito, NBR 10582) ----
BlocoRotulo 404 360 183 53

# ---- A2: LEGENDA ----
BlocoLegenda 25 296 185 117

# ---- A3: UNIFILAR DA ENTRADA ----
BlocoUnifilarEntrada 214 296 186 117

# ---- saidas ----
$dir = "$raiz\03_DESENHO"
C_SalvarPNG "$dir\_preview_prancha.png" $W $H 150
C_SalvarSVG "$dir\PRANCHA_A2.svg" $W $H
C_SalvarPDF "$dir\PRANCHA_A2.pdf" $W $H
C_SalvarDXF "$dir\PRANCHA_A2.dxf" $W $H
"OK - $(C_Count) primitivas -> PNG / SVG / PDF / DXF em $dir"
