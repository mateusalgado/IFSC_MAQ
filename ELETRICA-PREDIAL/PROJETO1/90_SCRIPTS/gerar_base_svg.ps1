# Gera um SVG de conferencia da base arquitetonica a partir de arquitetura.json
# Uso: powershell -File gerar_base_svg.ps1
$ErrorActionPreference = 'Stop'
$raiz = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$arq  = Get-Content "$raiz\00_BASE\arquitetura.json" -Raw -Encoding UTF8 | ConvertFrom-Json

$S = 60.0          # px por metro
$M = 60.0          # margem em px
$W = $arq.edificacao.largura * $S + 2*$M
$H = $arq.edificacao.altura  * $S + 2*$M

function PX($m) { [math]::Round($M + $m * $S, 2) }

$sb = New-Object System.Text.StringBuilder
[void]$sb.AppendLine("<svg xmlns='http://www.w3.org/2000/svg' width='$W' height='$H' viewBox='0 0 $W $H'>")
[void]$sb.AppendLine("<rect width='100%' height='100%' fill='white'/>")

# --- paredes ---
[void]$sb.AppendLine("<g id='paredes' fill='#111' stroke='none'>")
foreach ($p in $arq.paredes) {
  $x = PX $p.x1; $y = PX $p.y1
  $w = [math]::Round(($p.x2 - $p.x1) * $S, 2); $h = [math]::Round(($p.y2 - $p.y1) * $S, 2)
  [void]$sb.AppendLine("<rect x='$x' y='$y' width='$w' height='$h'><title>$($p.id) - $($p.nome)</title></rect>")
}
[void]$sb.AppendLine("</g>")

# --- divisorias leves ---
[void]$sb.AppendLine("<g id='divisorias_leves' fill='#666'>")
foreach ($p in $arq.divisorias_leves) {
  $x = PX $p.x1; $y = PX $p.y1
  $w = [math]::Round(($p.x2 - $p.x1) * $S, 2); $h = [math]::Round(($p.y2 - $p.y1) * $S, 2)
  [void]$sb.AppendLine("<rect x='$x' y='$y' width='$w' height='$h'/>")
}
[void]$sb.AppendLine("</g>")

# --- pilares ---
[void]$sb.AppendLine("<g id='pilares' fill='#000'>")
foreach ($p in $arq.pilares) {
  $x = PX ($p.cx - $p.lado/2); $y = PX ($p.cy - $p.lado/2)
  $s = [math]::Round($p.lado * $S, 2)
  [void]$sb.AppendLine("<rect x='$x' y='$y' width='$s' height='$s'/>")
}
[void]$sb.AppendLine("</g>")

# --- esquadrias (janelas) ---
[void]$sb.AppendLine("<g id='esquadrias' stroke='#0a0' stroke-width='2' fill='none'>")
foreach ($e in $arq.esquadrias) {
  $x1 = PX $e.x1; $x2 = PX $e.x2; $y = PX $e.y
  [void]$sb.AppendLine("<line x1='$x1' y1='$y' x2='$x2' y2='$y'/>")
}
[void]$sb.AppendLine("</g>")

# --- vaos de passagem ---
[void]$sb.AppendLine("<g id='vaos' stroke='#e60' stroke-width='2' fill='none' stroke-dasharray='6 4'>")
foreach ($v in $arq.vaos_passagem) {
  $x = PX $v.x1; $y = PX $v.y1
  $w = [math]::Round(($v.x2 - $v.x1) * $S, 2); $h = [math]::Round(($v.y2 - $v.y1) * $S, 2)
  [void]$sb.AppendLine("<rect x='$x' y='$y' width='$w' height='$h'><title>$($v.id) - $($v.nome) ($($v.largura) m)</title></rect>")
}
[void]$sb.AppendLine("</g>")

# --- ambientes (hachura leve + rotulo) ---
$cores = @{ 'producao' = '#fff3e0'; 'escritorio' = '#e3f2fd' }
[void]$sb.AppendLine("<g id='ambientes'>")
foreach ($a in $arq.ambientes) {
  $x = PX $a.x1; $y = PX $a.y1
  $w = [math]::Round(($a.x2 - $a.x1) * $S, 2); $h = [math]::Round(($a.y2 - $a.y1) * $S, 2)
  $c = $cores[$a.zona]
  [void]$sb.AppendLine("<rect x='$x' y='$y' width='$w' height='$h' fill='$c' opacity='0.55'/>")
  $cx = [math]::Round($x + $w/2, 2); $cy = [math]::Round($y + $h/2, 2)
  [void]$sb.AppendLine("<text x='$cx' y='$cy' font-family='Arial' font-size='13' text-anchor='middle' fill='#222'>$($a.nome)</text>")
  $cy2 = $cy + 15
  [void]$sb.AppendLine("<text x='$cx' y='$cy2' font-family='Arial' font-size='11' text-anchor='middle' fill='#666'>$($a.area) m2 | perim $($a.perimetro) m</text>")
}
[void]$sb.AppendLine("</g>")

# --- QM ---
$qm = $arq.pontos_notaveis.QM
$qx = PX ($qm.x - 0.4); $qy = PX ($qm.y - 0.15)
$qw = [math]::Round(0.8 * $S, 2); $qh = [math]::Round(0.3 * $S, 2)
$qtx = PX $qm.x; $qty = $qy - 6
[void]$sb.AppendLine("<rect x='$qx' y='$qy' width='$qw' height='$qh' fill='#f5e6c8' stroke='#000' stroke-width='1.5'/>")
[void]$sb.AppendLine("<text x='$qtx' y='$qty' font-family='Arial' font-size='13' text-anchor='middle' fill='#000'>QM</text>")

# --- cotas gerais ---
$yc = PX 12.6; $x0 = PX 0; $x1 = PX 15
[void]$sb.AppendLine("<line x1='$x0' y1='$yc' x2='$x1' y2='$yc' stroke='#c00' stroke-width='1'/>")
$xm = PX 7.5; $ytx = $yc - 5
[void]$sb.AppendLine("<text x='$xm' y='$ytx' font-family='Arial' font-size='13' text-anchor='middle' fill='#c00'>15,00 m</text>")
$xc = PX 15.6; $y0 = PX 0; $y1v = PX 12
[void]$sb.AppendLine("<line x1='$xc' y1='$y0' x2='$xc' y2='$y1v' stroke='#c00' stroke-width='1'/>")
$ym = PX 6; $xtx = $xc + 5
[void]$sb.AppendLine("<text x='$xtx' y='$ym' font-family='Arial' font-size='13' fill='#c00'>12,00 m</text>")

[void]$sb.AppendLine("</svg>")

$saida = "$raiz\00_BASE\base_arquitetonica.svg"
[System.IO.File]::WriteAllText($saida, $sb.ToString(), (New-Object System.Text.UTF8Encoding($false)))
"OK -> $saida"
