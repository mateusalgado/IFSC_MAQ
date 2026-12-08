# Backends PDF vetorial e DXF R12 para o canvas. Requer lib_canvas.ps1 carregado antes.

# ============================================================== BACKEND: PDF
function C_SalvarPDF([string]$caminho,[double]$larguraMM,[double]$alturaMM) {
  $K = 2.8346456693
  $W = [math]::Round($larguraMM*$K,2); $H = [math]::Round($alturaMM*$K,2)
  $altura = $alturaMM
  function PX([double]$mm) { [math]::Round($mm*$K,2) }
  function PY([double]$mm) { [math]::Round(($altura-$mm)*$K,2) }
  $inv = [System.Globalization.CultureInfo]::InvariantCulture
  function CC([string]$hex) {
    $q=_RGB $hex
    ([double]($q[0]/255)).ToString('0.###',$inv) + ' ' + ([double]($q[1]/255)).ToString('0.###',$inv) + ' ' + ([double]($q[2]/255)).ToString('0.###',$inv)
  }
  # _AsciiSeguro antes de escapar: as fontes base usam WinAnsiEncoding (CP1252)
  # e qualquer caractere fora dele sairia como "?" no PDF.
  function PEsc([string]$s) { (_AsciiSeguro $s).Replace('\','\\').Replace('(','\(').Replace(')','\)') }

  $paginas = @($script:DL | ForEach-Object { $_.pag } | Sort-Object -Unique)
  if ($paginas.Count -eq 0) { $paginas = @(1) }
  $streams = @()
foreach ($pgNum in $paginas) {
  $c = New-Object System.Text.StringBuilder
  [void]$c.AppendLine("1 J 1 j")
  foreach ($o in ($script:DL | Where-Object { $_.pag -eq $pgNum })) {
    $dashOn = $false
    if ($o.dash) { [void]$c.AppendLine("[3 2] 0 d"); $dashOn = $true }
    $lw = [math]::Round([double]$o.esp*$K,2)
    switch ($o.t) {
      'line' {
        [void]$c.AppendLine("$(CC $o.cor) RG $lw w")
        [void]$c.AppendLine("$(PX $o.x1) $(PY $o.y1) m $(PX $o.x2) $(PY $o.y2) l S")
      }
      'rect' {
        $r = "$(PX $o.x) $(PY ($o.y+$o.h)) $([math]::Round($o.w*$K,2)) $([math]::Round($o.h*$K,2)) re"
        if ($o.fill -and $o.cor -and $o.esp -gt 0) { [void]$c.AppendLine("$(CC $o.fill) rg $(CC $o.cor) RG $lw w $r B") }
        elseif ($o.fill) { [void]$c.AppendLine("$(CC $o.fill) rg $r f") }
        elseif ($o.cor -and $o.esp -gt 0) { [void]$c.AppendLine("$(CC $o.cor) RG $lw w $r S") }
      }
      'circ' {
        $k2 = 0.5522847498 * $o.r
        $cx = $o.cx; $cy = $o.cy; $r = $o.r
        $p = "$(PX ($cx-$r)) $(PY $cy) m " +
             "$(PX ($cx-$r)) $(PY ($cy-$k2)) $(PX ($cx-$k2)) $(PY ($cy-$r)) $(PX $cx) $(PY ($cy-$r)) c " +
             "$(PX ($cx+$k2)) $(PY ($cy-$r)) $(PX ($cx+$r)) $(PY ($cy-$k2)) $(PX ($cx+$r)) $(PY $cy) c " +
             "$(PX ($cx+$r)) $(PY ($cy+$k2)) $(PX ($cx+$k2)) $(PY ($cy+$r)) $(PX $cx) $(PY ($cy+$r)) c " +
             "$(PX ($cx-$k2)) $(PY ($cy+$r)) $(PX ($cx-$r)) $(PY ($cy+$k2)) $(PX ($cx-$r)) $(PY $cy) c"
        if ($o.fill -and $o.cor -and $o.esp -gt 0) { [void]$c.AppendLine("$(CC $o.fill) rg $(CC $o.cor) RG $lw w $p B") }
        elseif ($o.fill) { [void]$c.AppendLine("$(CC $o.fill) rg $p f") }
        elseif ($o.cor)  { [void]$c.AppendLine("$(CC $o.cor) RG $lw w $p S") }
      }
      'poly' {
        if ($o.pts.Count -ge 2) {
          $p = "$(PX $o.pts[0][0]) $(PY $o.pts[0][1]) m"
          for ($i=1; $i -lt $o.pts.Count; $i++) { $p += " $(PX $o.pts[$i][0]) $(PY $o.pts[$i][1]) l" }
          if ($o.fech) { $p += " h" }
          if ($o.fill -and $o.cor -and $o.esp -gt 0) { [void]$c.AppendLine("$(CC $o.fill) rg $(CC $o.cor) RG $lw w $p B") }
          elseif ($o.fill) { [void]$c.AppendLine("$(CC $o.fill) rg $p f") }
          elseif ($o.cor)  { [void]$c.AppendLine("$(CC $o.cor) RG $lw w $p S") }
        }
      }
      'text' {
        $fn = if ($o.bold) { '/F2' } else { '/F1' }
        $sz = [math]::Round($o.tam*$K,2)
        $off = (_AncOff $o.s $o.tam $o.bold $o.anc)
        [void]$c.AppendLine("BT $fn $sz Tf $(CC $o.cor) rg")
        if ($o.rot -ne 0) {
          $a = -$o.rot*[math]::PI/180
          $cs=[math]::Round([math]::Cos($a),5); $sn=[math]::Round([math]::Sin($a),5)
          $ox = $off*[math]::Cos($a); $oy = $off*[math]::Sin($a)
          [void]$c.AppendLine("$cs $sn $(-$sn) $cs $(PX ($o.x+$ox)) $(PY ($o.y-$oy)) Tm")
        } else {
          [void]$c.AppendLine("$(PX ($o.x+$off)) $(PY $o.y) Td")
        }
        [void]$c.AppendLine("($(PEsc $o.s)) Tj ET")
      }
    }
    if ($dashOn) { [void]$c.AppendLine("[] 0 d") }
  }

  $streams += ,$c.ToString()
}
  $enc = [System.Text.Encoding]::GetEncoding(1252)
  $nPag = $streams.Count
  # objetos: 1 catalogo, 2 pages, 3..(2+n) paginas, (3+n)..(2+2n) conteudos, +2 fontes
  $objFonte1 = 3 + 2*$nPag
  $objFonte2 = $objFonte1 + 1
  $kids = (1..$nPag | ForEach-Object { "$(2+$_) 0 R" }) -join " "
  $objs = @("<</Type/Catalog/Pages 2 0 R>>", "<</Type/Pages/Kids[$kids]/Count $nPag>>")
  for ($k=1; $k -le $nPag; $k++) {
    $objs += "<</Type/Page/Parent 2 0 R/MediaBox[0 0 $W $H]/Resources<</Font<</F1 $objFonte1 0 R/F2 $objFonte2 0 R>>>>/Contents $(2+$nPag+$k) 0 R>>"
  }
  for ($k=1; $k -le $nPag; $k++) { $objs += "__STREAM${k}__" }
  $objs += "<</Type/Font/Subtype/Type1/BaseFont/Helvetica/Encoding/WinAnsiEncoding>>"
  $objs += "<</Type/Font/Subtype/Type1/BaseFont/Helvetica-Bold/Encoding/WinAnsiEncoding>>"

  $ms = New-Object System.IO.MemoryStream
  $wb = { param([byte[]]$b) $ms.Write($b,0,$b.Length) }
  $ws = { param([string]$s) $bb = $enc.GetBytes($s); $ms.Write($bb,0,$bb.Length) }

  & $ws "%PDF-1.4`n"
  & $wb ([byte[]]@(0x25,0xE2,0xE3,0xCF,0xD3,0x0A))
  $offs = @()
  for ($i=0; $i -lt $objs.Count; $i++) {
    $offs += $ms.Length
    $n = $i+1
    if ($objs[$i] -match '^__STREAM(\d+)__$') {
      $sb2 = $enc.GetBytes($streams[[int]$matches[1]-1])
      & $ws "$n 0 obj`n<</Length $($sb2.Length)>>`nstream`n"
      & $wb $sb2
      & $ws "`nendstream`nendobj`n"
    } else {
      & $ws "$n 0 obj`n$($objs[$i])`nendobj`n"
    }
  }
  $xref = $ms.Length
  & $ws "xref`n0 $($objs.Count+1)`n0000000000 65535 f `n"
  foreach ($o in $offs) { & $ws ("{0:0000000000} 00000 n `n" -f $o) }
  & $ws "trailer`n<</Size $($objs.Count+1)/Root 1 0 R>>`nstartxref`n$xref`n%%EOF`n"

  [System.IO.File]::WriteAllBytes($caminho, $ms.ToArray())
  $ms.Dispose()
}

# ============================================================== BACKEND: DXF
function C_SalvarDXF([string]$caminho,[double]$larguraMM,[double]$alturaMM) {
  $altura = $alturaMM
  function DY([double]$mm) { [math]::Round($altura-$mm,4) }
  function DX([double]$mm) { [math]::Round($mm,4) }
  function ACI([string]$hex) {
    if (-not $hex) { return 7 }
    $q = _RGB $hex; $r=$q[0]; $g=$q[1]; $b=$q[2]
    if ($r -lt 60 -and $g -lt 60 -and $b -lt 60) { return 7 }
    if ($r -gt 230 -and $g -gt 230 -and $b -gt 230) { return 254 }
    if ($r -gt $g -and $r -gt $b) { return 1 }
    if ($g -gt $r -and $g -gt $b) { return 3 }
    if ($b -gt $r -and $b -gt $g) { return 5 }
    if ($r -gt 150 -and $g -gt 150) { return 2 }
    if ($r -gt 150 -and $b -gt 150) { return 6 }
    return 8
  }
  $layers = @{}
  foreach ($o in $script:DL) { if (-not $layers.ContainsKey($o.lay)) { $layers[$o.lay] = (ACI $o.cor) } }

  $sb = New-Object System.Text.StringBuilder
  function G($cod,$val) { [void]$sb.AppendLine("$cod"); [void]$sb.AppendLine("$val") }

  G 0 'SECTION'; G 2 'HEADER'
  G 9 '$ACADVER'; G 1 'AC1009'
  G 9 '$INSBASE'; G 10 0; G 20 0; G 30 0
  G 9 '$EXTMIN';  G 10 0; G 20 0; G 30 0
  G 9 '$EXTMAX';  G 10 $larguraMM; G 20 $alturaMM; G 30 0
  G 0 'ENDSEC'

  G 0 'SECTION'; G 2 'TABLES'
  G 0 'TABLE'; G 2 'LAYER'; G 70 $layers.Count
  foreach ($k in $layers.Keys) { G 0 'LAYER'; G 2 $k; G 70 0; G 62 $layers[$k]; G 6 'CONTINUOUS' }
  G 0 'ENDTAB'; G 0 'ENDSEC'

  G 0 'SECTION'; G 2 'ENTITIES'
  foreach ($o in $script:DL) {
    $lay = $o.lay; $col = (ACI $o.cor)
    switch ($o.t) {
      'line' {
        G 0 'LINE'; G 8 $lay; G 62 $col
        G 10 (DX $o.x1); G 20 (DY $o.y1); G 30 0
        G 11 (DX $o.x2); G 21 (DY $o.y2); G 31 0
      }
      'rect' {
        if ($o.fill) {
          G 0 'SOLID'; G 8 $lay; G 62 (ACI $o.fill)
          G 10 (DX $o.x);        G 20 (DY ($o.y+$o.h)); G 30 0
          G 11 (DX ($o.x+$o.w)); G 21 (DY ($o.y+$o.h)); G 31 0
          G 12 (DX $o.x);        G 22 (DY $o.y);        G 32 0
          G 13 (DX ($o.x+$o.w)); G 23 (DY $o.y);        G 33 0
        }
        if ($o.cor -and $o.esp -gt 0) {
          $p = @(@($o.x,$o.y),@(($o.x+$o.w),$o.y),@(($o.x+$o.w),($o.y+$o.h)),@($o.x,($o.y+$o.h)),@($o.x,$o.y))
          for ($i=0; $i -lt 4; $i++) {
            G 0 'LINE'; G 8 $lay; G 62 $col
            G 10 (DX $p[$i][0]);     G 20 (DY $p[$i][1]);     G 30 0
            G 11 (DX $p[$i+1][0]);   G 21 (DY $p[$i+1][1]);   G 31 0
          }
        }
      }
      'circ' {
        G 0 'CIRCLE'; G 8 $lay; G 62 $col
        G 10 (DX $o.cx); G 20 (DY $o.cy); G 30 0; G 40 ([math]::Round($o.r,4))
      }
      'poly' {
        $n = $o.pts.Count
        $lim = if ($o.fech) { $n } else { $n-1 }
        for ($i=0; $i -lt $lim; $i++) {
          $a = $o.pts[$i]; $b = $o.pts[(($i+1) % $n)]
          G 0 'LINE'; G 8 $lay; G 62 $col
          G 10 (DX $a[0]); G 20 (DY $a[1]); G 30 0
          G 11 (DX $b[0]); G 21 (DY $b[1]); G 31 0
        }
      }
      'text' {
        $just = switch ($o.anc) { 'middle' {1} 'end' {2} default {0} }
        G 0 'TEXT'; G 8 $lay; G 62 $col
        G 10 (DX $o.x); G 20 (DY $o.y); G 30 0
        G 40 ([math]::Round($o.tam,3))
        G 1 $o.s
        G 50 ([math]::Round((-$o.rot),3))
        G 72 $just
        if ($just -ne 0) { G 11 (DX $o.x); G 21 (DY $o.y); G 31 0 }
      }
    }
  }
  G 0 'ENDSEC'
  G 0 'EOF'
  [System.IO.File]::WriteAllText($caminho, $sb.ToString(), (New-Object System.Text.UTF8Encoding($false)))
}
