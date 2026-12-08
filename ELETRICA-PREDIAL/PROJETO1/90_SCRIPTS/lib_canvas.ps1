# ============================================================================
# CANVAS MULTI-BACKEND
# O desenho e descrito uma unica vez como display list (em MILIMETROS de papel,
# origem no canto superior-esquerdo, Y para BAIXO) e depois renderizado em
# PNG (conferencia), SVG, PDF vetorial e DXF (CAD).
# ============================================================================

$script:DL = New-Object System.Collections.ArrayList
$script:LayerAtual = '0'
$script:PagAtual = 1

function C_Novo { $script:DL = New-Object System.Collections.ArrayList; $script:LayerAtual = '0'; $script:PagAtual = 1 }
function C_Layer([string]$n) { $script:LayerAtual = $n }
function C_Count { $script:DL.Count }
function C_Pagina([int]$n) { $script:PagAtual = $n }
function C_NovaPagina { $script:PagAtual++ ; return $script:PagAtual }
function C_TotalPaginas { if ($script:DL.Count -eq 0) { 1 } else { ($script:DL | ForEach-Object { $_.pag } | Measure-Object -Maximum).Maximum } }

function C_Line($x1,$y1,$x2,$y2,$cor='#000000',$esp=0.25,$dash=$null) {
  [void]$script:DL.Add(@{t='line';x1=[double]$x1;y1=[double]$y1;x2=[double]$x2;y2=[double]$y2;cor=$cor;esp=[double]$esp;dash=$dash;lay=$script:LayerAtual;pag=$script:PagAtual})
}
function C_Rect($x,$y,$w,$h,$fill=$null,$cor='#000000',$esp=0.25,$dash=$null) {
  [void]$script:DL.Add(@{t='rect';x=[double]$x;y=[double]$y;w=[double]$w;h=[double]$h;fill=$fill;cor=$cor;esp=[double]$esp;dash=$dash;lay=$script:LayerAtual;pag=$script:PagAtual})
}
function C_Circle($cx,$cy,$r,$fill=$null,$cor='#000000',$esp=0.25) {
  [void]$script:DL.Add(@{t='circ';cx=[double]$cx;cy=[double]$cy;r=[double]$r;fill=$fill;cor=$cor;esp=[double]$esp;lay=$script:LayerAtual;pag=$script:PagAtual})
}
# pts = array de @(x,y)
function C_Poly($pts,$fill=$null,$cor='#000000',$esp=0.25,$fechado=$false,$dash=$null) {
  [void]$script:DL.Add(@{t='poly';pts=$pts;fill=$fill;cor=$cor;esp=[double]$esp;fech=$fechado;dash=$dash;lay=$script:LayerAtual;pag=$script:PagAtual})
}
function C_Text($x,$y,$txt,$tam=2.0,$anc='start',$cor='#000000',$bold=$false,$rot=0) {
  [void]$script:DL.Add(@{t='text';x=[double]$x;y=[double]$y;s="$txt";tam=[double]$tam;anc=$anc;cor=$cor;bold=[bool]$bold;rot=[double]$rot;lay=$script:LayerAtual;pag=$script:PagAtual})
}
# arco aproximado por polilinha (usado nos semicirculos das tomadas)
function C_Arc([double]$cx,[double]$cy,[double]$r,[double]$a1,[double]$a2,$fill=$null,$cor="#000000",[double]$esp=0.25,[bool]$fechado=$true) {
  $pts=@(); $n=16
  for ($i=0; $i -le $n; $i++) {
    $a = ($a1 + ($a2-$a1)*$i/$n) * [math]::PI/180
    $pts += ,@(($cx + $r*[math]::Cos($a)), ($cy + $r*[math]::Sin($a)))
  }
  C_Poly $pts $fill $cor $esp $fechado
}

# ---------------------------------------------------------------- utilidades
function _RGB([string]$hex) {
  if (-not $hex) { return $null }
  $h = $hex.TrimStart('#')
  if ($h.Length -eq 3) { $h = "$($h[0])$($h[0])$($h[1])$($h[1])$($h[2])$($h[2])" }
  return @([Convert]::ToInt32($h.Substring(0,2),16), [Convert]::ToInt32($h.Substring(2,2),16), [Convert]::ToInt32($h.Substring(4,2),16))
}

# larguras Helvetica (AFM/1000) para ancoragem de texto
$script:HelvW = @{}
$_w = '278 278 355 556 556 889 667 191 333 333 389 584 278 333 278 278 556 556 556 556 556 556 556 556 556 556 278 278 584 584 584 556 1015 667 667 722 722 667 611 778 722 278 500 667 556 833 722 778 667 778 722 667 611 722 667 944 667 667 611 278 278 278 469 556 333 556 556 500 556 556 278 556 556 222 222 500 222 833 556 556 556 556 333 500 278 556 500 722 500 500 500 334 260 334 584'
$i=32; foreach ($v in $_w.Split(' ')) { $script:HelvW[[char]$i] = [double]$v/1000.0; $i++ }
function _TxtW([string]$s,[double]$tam,[bool]$bold) {
  $w = 0.0
  foreach ($c in $s.ToCharArray()) { $w += $(if ($script:HelvW.ContainsKey($c)) { $script:HelvW[$c] } else { 0.55 }) }
  if ($bold) { $w *= 1.06 }
  return $w * $tam
}
function _AncOff([string]$s,[double]$tam,[bool]$bold,[string]$anc) {
  switch ($anc) { 'middle' { -(_TxtW $s $tam $bold)/2 } 'end' { -(_TxtW $s $tam $bold) } default { 0 } }
}

# ============================================================== BACKEND: PNG
function C_SalvarPNG([string]$caminho,[double]$larguraMM,[double]$alturaMM,[double]$dpi=150,[int]$pagina=0) {
  Add-Type -AssemblyName System.Drawing
  $k = $dpi / 25.4                     # px por mm
  $W = [int][math]::Round($larguraMM*$k); $H = [int][math]::Round($alturaMM*$k)
  $bmp = New-Object System.Drawing.Bitmap($W,$H)
  $g = [System.Drawing.Graphics]::FromImage($bmp)
  $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
  $g.TextRenderingHint = [System.Drawing.Text.TextRenderingHint]::AntiAlias
  $g.Clear([System.Drawing.Color]::White)

  function _Pen($cor,$esp,$dash) {
    $c = _RGB $cor
    $p = New-Object System.Drawing.Pen(([System.Drawing.Color]::FromArgb($c[0],$c[1],$c[2])), [float]([math]::Max($esp*$k,0.8)))
    if ($dash) { $p.DashStyle = [System.Drawing.Drawing2D.DashStyle]::Dash }
    return $p
  }
  function _Brush($cor) { $c = _RGB $cor; New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb($c[0],$c[1],$c[2])) }

  $lista = if ($pagina -gt 0) { @($script:DL | Where-Object { $_.pag -eq $pagina }) } else { $script:DL }
  foreach ($o in $lista) {
    switch ($o.t) {
      'line' { $p=_Pen $o.cor $o.esp $o.dash; $g.DrawLine($p,[float]($o.x1*$k),[float]($o.y1*$k),[float]($o.x2*$k),[float]($o.y2*$k)); $p.Dispose() }
      'rect' {
        if ($o.fill) { $b=_Brush $o.fill; $g.FillRectangle($b,[float]($o.x*$k),[float]($o.y*$k),[float]($o.w*$k),[float]($o.h*$k)); $b.Dispose() }
        if ($o.cor -and $o.esp -gt 0) { $p=_Pen $o.cor $o.esp $o.dash; $g.DrawRectangle($p,[float]($o.x*$k),[float]($o.y*$k),[float]($o.w*$k),[float]($o.h*$k)); $p.Dispose() }
      }
      'circ' {
        $d=[float]($o.r*2*$k); $x=[float](($o.cx-$o.r)*$k); $y=[float](($o.cy-$o.r)*$k)
        if ($o.fill) { $b=_Brush $o.fill; $g.FillEllipse($b,$x,$y,$d,$d); $b.Dispose() }
        if ($o.cor -and $o.esp -gt 0) { $p=_Pen $o.cor $o.esp $null; $g.DrawEllipse($p,$x,$y,$d,$d); $p.Dispose() }
      }
      'poly' {
        $arr = @(); foreach ($q in $o.pts) { $arr += (New-Object System.Drawing.PointF([float]($q[0]*$k),[float]($q[1]*$k))) }
        if ($arr.Count -ge 2) {
          if ($o.fill) { $b=_Brush $o.fill; $g.FillPolygon($b,[System.Drawing.PointF[]]$arr); $b.Dispose() }
          if ($o.cor -and $o.esp -gt 0) {
            $p=_Pen $o.cor $o.esp $o.dash
            if ($o.fech) { $g.DrawPolygon($p,[System.Drawing.PointF[]]$arr) } else { $g.DrawLines($p,[System.Drawing.PointF[]]$arr) }
            $p.Dispose()
          }
        }
      }
      'text' {
        $st = if ($o.bold) { [System.Drawing.FontStyle]::Bold } else { [System.Drawing.FontStyle]::Regular }
        # tam em mm = altura da fonte; GDI usa em pontos -> converte via pixels
        $fnt = New-Object System.Drawing.Font('Arial', [float]($o.tam*$k*0.75), $st, [System.Drawing.GraphicsUnit]::Pixel)
        $b = _Brush $o.cor
        $off = _AncOff $o.s $o.tam $o.bold $o.anc
        $st2 = $g.Save()
        $g.TranslateTransform([float]($o.x*$k),[float]($o.y*$k))
        if ($o.rot -ne 0) { $g.RotateTransform([float]$o.rot) }
        $g.DrawString($o.s,$fnt,$b,[float]($off*$k),[float](-$o.tam*$k*0.78))
        $g.Restore($st2)
        $fnt.Dispose(); $b.Dispose()
      }
    }
  }
  $g.Dispose()
  $bmp.Save($caminho,[System.Drawing.Imaging.ImageFormat]::Png)
  $bmp.Dispose()
}

# ============================================================== BACKEND: SVG
function C_SalvarSVG([string]$caminho,[double]$larguraMM,[double]$alturaMM) {
  $sb = New-Object System.Text.StringBuilder
  [void]$sb.AppendLine("<svg xmlns='http://www.w3.org/2000/svg' width='${larguraMM}mm' height='${alturaMM}mm' viewBox='0 0 $larguraMM $alturaMM'>")
  [void]$sb.AppendLine("<rect width='$larguraMM' height='$alturaMM' fill='#ffffff'/>")
  $layAnt = $null
  $lista = if ($pagina -gt 0) { @($script:DL | Where-Object { $_.pag -eq $pagina }) } else { $script:DL }
  foreach ($o in $lista) {
    if ($o.lay -ne $layAnt) {
      if ($null -ne $layAnt) { [void]$sb.AppendLine("</g>") }
      [void]$sb.AppendLine("<g id='$($o.lay)'>"); $layAnt = $o.lay
    }
    $f = if ($o.fill) { $o.fill } else { 'none' }
    $sk = if ($o.cor -and $o.esp -gt 0) { " stroke='$($o.cor)' stroke-width='$($o.esp)'" } else { " stroke='none'" }
    $dd = if ($o.dash) { " stroke-dasharray='$($o.dash)'" } else { '' }
    switch ($o.t) {
      'line' { [void]$sb.AppendLine("<line x1='$($o.x1)' y1='$($o.y1)' x2='$($o.x2)' y2='$($o.y2)'$sk$dd/>") }
      'rect' { [void]$sb.AppendLine("<rect x='$($o.x)' y='$($o.y)' width='$($o.w)' height='$($o.h)' fill='$f'$sk$dd/>") }
      'circ' { [void]$sb.AppendLine("<circle cx='$($o.cx)' cy='$($o.cy)' r='$($o.r)' fill='$f'$sk/>") }
      'poly' {
        $p = ($o.pts | ForEach-Object { "$([math]::Round($_[0],3)),$([math]::Round($_[1],3))" }) -join ' '
        $tag = if ($o.fech) { 'polygon' } else { 'polyline' }
        [void]$sb.AppendLine("<$tag points='$p' fill='$f'$sk$dd/>")
      }
      'text' {
        $anc = switch ($o.anc) { 'middle' {'middle'} 'end' {'end'} default {'start'} }
        $pw = if ($o.bold) { 'bold' } else { 'normal' }
        $tr = if ($o.rot -ne 0) { " transform='rotate($($o.rot) $($o.x) $($o.y))'" } else { '' }
        $e = $o.s.Replace('&','&amp;').Replace('<','&lt;').Replace('>','&gt;')
        [void]$sb.AppendLine("<text x='$($o.x)' y='$($o.y)' font-family='Arial, Helvetica, sans-serif' font-size='$($o.tam)' text-anchor='$anc' fill='$($o.cor)' font-weight='$pw'$tr>$e</text>")
      }
    }
  }
  if ($null -ne $layAnt) { [void]$sb.AppendLine("</g>") }
  [void]$sb.AppendLine("</svg>")
  [System.IO.File]::WriteAllText($caminho, $sb.ToString(), (New-Object System.Text.UTF8Encoding($false)))
}

# ============================================================================
# TRANSLITERACAO PARA CP1252
# As fontes base do PDF (Helvetica/Helvetica-Bold) usam WinAnsiEncoding, que e
# o CP1252. Qualquer caractere fora dele vira "?" no arquivo final — era o que
# acontecia com as letras gregas, os sinais de <= e >=, as setas e os
# caracteres de moldura dos diagramas. Aqui cada um recebe um equivalente
# tecnico legivel. Os simbolos que JA existem no CP1252 (° ± µ ² ³ × ÷ – —
# aspas tipograficas, reticencias) nao sao tocados.
# ============================================================================
$script:MapaCP1252 = @{
  # --- letras gregas ---
  [char]0x03B7='eta';   [char]0x03C6='fi';    [char]0x03A6='FI';   [char]0x0394='delta'
  [char]0x2206='delta'; [char]0x03C0='pi';    [char]0x03A9='ohm';  [char]0x0393='Gama'
  [char]0x03A3='Soma';  [char]0x03C1='rho';   [char]0x03B8='theta';[char]0x03BB='lambda'
  [char]0x03B1='alfa';  [char]0x03B2='beta';  [char]0x03B3='gama'; [char]0x03C3='sigma'
  # --- relacoes e operadores ---
  [char]0x2264='<=';    [char]0x2265='>=';    [char]0x2248='~';    [char]0x2245='~'
  [char]0x2260='<>';    [char]0x2261='=';     [char]0x2212='-';    [char]0x221A='raiz'
  [char]0x2208=' em ';  [char]0x221E='inf'
  # --- setas ---
  [char]0x2192='->';    [char]0x2190='<-';    [char]0x2194='<->';  [char]0x2193='v'
  [char]0x2191='^';     [char]0x21D2='=>';    [char]0x21B3='->';   [char]0x27A1='->'
  # --- piso e teto (parte inteira) ---
  [char]0x230A='[';     [char]0x230B=']';     [char]0x2308='[';    [char]0x2309=']'
  # --- marcas de verificacao ---
  [char]0x2714='OK';    [char]0x2713='OK';    [char]0x2705='OK'
  # --- marcadores e avisos ---
  [char]0x25CF='-';     [char]0x25CB='o';     [char]0x25A1='[ ]';  [char]0x25BC='v'
  [char]0x25BD='v';     [char]0x25BA='>';     [char]0x25B6='>';    [char]0x2605='*'
  [char]0x2B50='*';     [char]0x26A0='!';     [char]0x26D4='!';    [char]0x2139='i'
  # --- molduras de diagrama ---
  [char]0x2500='-';     [char]0x2502='|';     [char]0x250C='+';    [char]0x2510='+'
  [char]0x2514='+';     [char]0x2518='+';     [char]0x251C='+';    [char]0x2524='+'
  [char]0x252C='+';     [char]0x2534='+';     [char]0x253C='+';    [char]0x2590='|'
  [char]0x2580='-';     [char]0x2584='-';     [char]0x2588='#'
  # --- sobrescritos, subscritos e diversos ---
  [char]0x207D='(';     [char]0x207E=')';     [char]0x207B='-';    [char]0x2074='4'
  [char]0x2080='0';     [char]0x2081='1';     [char]0x2082='2';    [char]0x2083='3'
  [char]0x1D43='a';     [char]0x2011='-';     [char]0x2033='"';    [char]0x2032="'"
  [char]0x2113='l';     [char]0x22EE=':';     [char]0x2322='-';    [char]0x23DA='PE'
  [char]0xFE0F=''
}
function _AsciiSeguro([string]$s) {
  if (-not $s) { return $s }
  $sb = New-Object System.Text.StringBuilder
  foreach ($ch in $s.ToCharArray()) {
    if ([int]$ch -lt 128) { [void]$sb.Append($ch); continue }
    if ($script:MapaCP1252.ContainsKey($ch)) { [void]$sb.Append($script:MapaCP1252[$ch]); continue }
    if ([char]::IsSurrogate($ch)) { continue }          # emoji: descarta
    $b = [Text.Encoding]::GetEncoding(1252).GetBytes([string]$ch)
    if ($b.Length -eq 1 -and $b[0] -ne 63) { [void]$sb.Append($ch) }   # ja cabe no CP1252
    elseif ([int]$ch -eq 63) { [void]$sb.Append($ch) }
    # qualquer outro caractere desconhecido e descartado, nunca vira "?"
  }
  return $sb.ToString()
}