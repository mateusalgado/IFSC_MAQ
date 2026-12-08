# ============================================================================
# VALIDADOR / LEITOR DE DXF
# Le um DXF de volta, confere a integridade estrutural e re-desenha em PNG.
# Serve como teste de ida-e-volta: se o PNG sai certo, a geometria e a estrutura
# do arquivo estao coerentes. Uso:  dxf_validar.ps1 -Dxf <arq> [-Png <arq>]
# ============================================================================
param([Parameter(Mandatory=$true)][string]$Dxf,[string]$Png,[double]$Dpi=120)
$ErrorActionPreference='Stop'

$linhas = [System.IO.File]::ReadAllLines($Dxf, [System.Text.Encoding]::UTF8)
if ($linhas.Count % 2 -ne 0) { "AVISO: numero impar de linhas ($($linhas.Count)) - DXF deve ter pares codigo/valor" }

# ---------- tokeniza em pares (codigo, valor) ----------
$script:virgulas = 0
$pares = New-Object System.Collections.ArrayList
for ($i=0; $i -lt $linhas.Count-1; $i+=2) {
  $c = $linhas[$i].Trim()
  if ($c -notmatch '^-?\d+$') { "ERRO: codigo nao numerico na linha $($i+1): '$c'"; break }
  $cn = [int]$c
  $ehNumerico = ($cn -ge 10 -and $cn -le 59) -or ($cn -ge 140 -and $cn -le 149) -or ($cn -ge 210 -and $cn -le 239) -or ($cn -ge 1010 -and $cn -le 1059)
  if ($ehNumerico -and $linhas[$i+1] -match '^-?[0-9]+,[0-9]') { $script:virgulas++ }
  [void]$pares.Add(@([int]$c, $linhas[$i+1]))
}

# ---------- varre secoes ----------
$sec=''; $tabela=''
$layers=@{}; $ltypes=@{}; $styles=@{}; $blkrecs=@{}; $blocos=@{}
$handles=@{}; $owners=New-Object System.Collections.ArrayList
$ents=New-Object System.Collections.ArrayList
$script:blocoAtual=$null
$ent=$null; $tipo=''
$secStack=0
$erros=New-Object System.Collections.ArrayList

function Fim($e) {
  if ($null -eq $e) { return }
  if ($e._tab) { return }                      # entradas de tabela nao sao entidades
  if ($script:blocoAtual -and $script:blocoAtual -ne '__pendente__') { [void]$blocos[$script:blocoAtual].ents.Add($e) }
  elseif ($script:secAtual -eq 'ENTITIES') { [void]$ents.Add($e) }
}

for ($i=0; $i -lt $pares.Count; $i++) {
  $cod = $pares[$i][0]; $val = $pares[$i][1]
  if ($cod -eq 0) {
    Fim $ent; $ent=$null
    switch ($val) {
      'SECTION' { $secStack++; $sec = $pares[$i+1][1]; $script:secAtual = $sec }
      'ENDSEC'  { $secStack--; $sec='' ; $script:secAtual=''; $tabela='' }
      'TABLE'   { $tabela = $pares[$i+1][1]
                  for ($j=$i+1; $j -lt $i+8; $j++) { if ($pares[$j][0] -eq 5) { $handles[$pares[$j][1]] = 'TABLE'; break } } }
      'ENDTAB'  { $tabela='' }
      'BLOCK'   { $script:blocoAtual='__pendente__' }
      'ENDBLK'  { $script:blocoAtual=$null }
      'EOF'     { }
      default {
        if ($sec -eq 'TABLES') {
          $tipo=$val; $ent=@{t=$val; _tab=$tabela}
        } elseif ($sec -eq 'BLOCKS' -or $sec -eq 'ENTITIES') {
          $tipo=$val; $ent=@{t=$val}
        } elseif ($sec -eq 'OBJECTS') { $tipo=$val; $ent=$null }
        else { $ent=$null }
      }
    }
    continue
  }
  if ($null -eq $ent) {
    # cabecalho de BLOCK
    if ($script:blocoAtual -eq '__pendente__' -and $cod -eq 2) {
      $script:blocoAtual = $val
      if (-not $blocos.ContainsKey($val)) { $blocos[$val]=@{ents=(New-Object System.Collections.ArrayList); base=@(0,0)} }
    }
    if ($script:blocoAtual -and $script:blocoAtual -ne '__pendente__') {
      if ($cod -eq 10) { $blocos[$script:blocoAtual].base[0]=[double]$val }
      if ($cod -eq 20) { $blocos[$script:blocoAtual].base[1]=[double]$val }
    }
    continue
  }
  switch ($cod) {
    5   { $ent.h=$val; if ($handles.ContainsKey($val)) { [void]$erros.Add("handle duplicado: $val") } else { $handles[$val]=$ent.t } }
    105 { $ent.h=$val; if ($handles.ContainsKey($val)) { [void]$erros.Add("handle duplicado: $val") } else { $handles[$val]=$ent.t } }
    330 { $ent.own=$val; [void]$owners.Add($val) }
    8   { $ent.lay=$val }
    2   { $ent.nome=$val }
    6   { $ent.lt=$val }
    7   { $ent.est=$val }
    62  { $ent.cor=[int]$val }
    370 { $ent.lw=[int]$val }
    1   { $ent.s=$val }
    40  { $ent.r=[double]$val; $ent.h40=[double]$val }
    41  { $ent.e41=[double]$val }
    50  { $ent.a1=[double]$val }
    51  { $ent.a2=[double]$val }
    70  { $ent.f70=[int]$val }
    72  { $ent.f72=[int]$val }
    73  { $ent.f73=[int]$val }
    90  { $ent.n90=[int]$val }
    93  { $ent.n93=[int]$val; $ent.Remove('px'); $ent.Remove('py') }
    10  { if ($ent.ContainsKey('px')) { [void]$ent.px.Add([double]$val) } else { $ent.px=New-Object System.Collections.ArrayList; [void]$ent.px.Add([double]$val) } ; $ent.x=[double]$val }
    20  { if ($ent.ContainsKey('py')) { [void]$ent.py.Add([double]$val) } else { $ent.py=New-Object System.Collections.ArrayList; [void]$ent.py.Add([double]$val) } ; $ent.y=[double]$val }
    11  { $ent.x2=[double]$val }
    21  { $ent.y2=[double]$val }
    12  { $ent.x3=[double]$val }
    22  { $ent.y3=[double]$val }
    13  { $ent.x4=[double]$val }
    23  { $ent.y4=[double]$val }
    42  { $ent.e42=[double]$val }
    43  { $ent.e43=[double]$val }
  }
  if ($sec -eq 'TABLES') {
    if ($ent.t -eq 'LAYER' -and $ent.nome) { $layers[$ent.nome]=$ent }
    if ($ent.t -eq 'LTYPE' -and $ent.nome) { $ltypes[$ent.nome]=$ent }
    if ($ent.t -eq 'STYLE' -and $ent.nome) { $styles[$ent.nome]=$ent }
    if ($ent.t -eq 'BLOCK_RECORD' -and $ent.nome) { $blkrecs[$ent.nome]=$ent }
  }
}
Fim $ent

# ---------- verificacoes ----------
"== ESTRUTURA =="
"  pares codigo/valor .... $($pares.Count)"
"  secoes balanceadas .... $(if($secStack -eq 0){'OK'}else{"ERRO (saldo $secStack)"})"
"  separador decimal ..... $(if($script:virgulas -eq 0){'OK (ponto)'}else{"ERRO: $($script:virgulas) valores com VIRGULA - o AutoCAD rejeita"})"
"  handles unicos ........ $($handles.Count)"
"  LAYERs ................ $($layers.Count)  [$(($layers.Keys|Select-Object -First 6) -join ', ')...]"
"  LTYPEs ................ $($ltypes.Count)"
"  STYLEs ................ $($styles.Count)"
"  BLOCK_RECORDs ......... $($blkrecs.Count)"
"  BLOCKs definidos ...... $($blocos.Count)"
foreach ($bn in $blocos.Keys) { "      bloco '$bn': $($blocos[$bn].ents.Count) entidades" }
"  entidades no modelo ... $($ents.Count)"

foreach ($o in ($owners | Sort-Object -Unique)) {
  if ($o -ne '0' -and -not $handles.ContainsKey($o)) { [void]$erros.Add("owner inexistente: $o") }
}
$usados=@{}
function Varre($lista) {
  foreach ($e in $lista) {
    if ($e.lay) { $usados[$e.lay]=$true }
    if ($e.t -eq 'INSERT' -and $e.nome) {
      if (-not $blocos.ContainsKey($e.nome)) { [void]$erros.Add("INSERT referencia bloco inexistente: $($e.nome)") }
      if (-not $blkrecs.ContainsKey($e.nome)) { [void]$erros.Add("bloco sem BLOCK_RECORD: $($e.nome)") }
    }
    if ($e.t -eq 'TEXT' -and $e.est -and -not $styles.ContainsKey($e.est)) { [void]$erros.Add("TEXT com estilo inexistente: $($e.est)") }
    if ($e.lt -and $e.lt -ne 'BYLAYER' -and -not $ltypes.ContainsKey($e.lt)) { [void]$erros.Add("tipo de linha inexistente: $($e.lt)") }
  }
}
Varre $ents
foreach ($b in $blocos.Values) { Varre $b.ents }
foreach ($l in $usados.Keys) { if ($l -ne '0' -and -not $layers.ContainsKey($l)) { [void]$erros.Add("layer usada mas nao definida: $l") } }

""
if ($erros.Count -eq 0) { "== VALIDACAO: NENHUM ERRO ==" }
else { "== VALIDACAO: $($erros.Count) PROBLEMA(S) =="; $erros | Select-Object -Unique | ForEach-Object { "  - $_" } }

# ---------- contagem por tipo ----------
""
"== ENTIDADES POR TIPO (modelo) =="
$ents | Group-Object -Property {$_['t']} | Sort-Object Count -Descending | ForEach-Object { "  {0,-14} {1,6}" -f $_.Name, $_.Count }

if ($env:DXFDUMP) {
  "`n== DUMP DAS ENTIDADES DO MODELO =="
  foreach ($e in $ents) {
    $px = if ($e.ContainsKey('px')) { "px[$($e.px.Count)]=$($e.px[0])" } else { 'px=AUSENTE' }
    $py = if ($e.ContainsKey('py')) { "py[$($e.py.Count)]=$($e.py[0])" } else { 'py=AUSENTE' }
    "  {0,-12} nome={1,-12} {2,-16} {3,-16} lay={4}" -f $e.t, $e.nome, $px, $py, $e.lay
  }
}
# ---------- render de ida-e-volta ----------
if ($Png) {
  Add-Type -AssemblyName System.Drawing
  # extensao
  $minx=1e18;$miny=1e18;$maxx=-1e18;$maxy=-1e18
  function Ext($x,$y) {
    if ($x -lt $script:minx) { $script:minx=$x }; if ($x -gt $script:maxx) { $script:maxx=$x }
    if ($y -lt $script:miny) { $script:miny=$y }; if ($y -gt $script:maxy) { $script:maxy=$y }
  }
  $script:minx=1e18;$script:miny=1e18;$script:maxx=-1e18;$script:maxy=-1e18
  function Percorre($lista,$ox,$oy,$esc,$rot,$prof) {
    if ($prof -gt 6) { return }
    $cs=[math]::Cos($rot*[math]::PI/180); $sn=[math]::Sin($rot*[math]::PI/180)
    foreach ($e in $lista) {
      function TX($x,$y) { ,@( ($ox + (($x*$cs - $y*$sn)*$esc)), ($oy + (($x*$sn + $y*$cs)*$esc)) ) }
      switch ($e.t) {
        'LINE' { $a=TX $e.px[0] $e.py[0]; $b=TX $e.x2 $e.y2; Ext $a[0] $a[1]; Ext $b[0] $b[1] }
        'CIRCLE' { $a=TX $e.px[0] $e.py[0]; Ext ($a[0]-$e.r*$esc) ($a[1]-$e.r*$esc); Ext ($a[0]+$e.r*$esc) ($a[1]+$e.r*$esc) }
        'ARC' {
          $a=TX $e.px[0] $e.py[0]
          $rr=[double]$e.r*$esc
          $aa1=[double]$e.a1; $aa2=[double]$e.a2
          $sp=$aa2-$aa1; if($sp -lt 0){$sp+=360}
          for($q=0;$q -le 12;$q++){
            $ang=($aa1 + $sp*$q/12.0 + $rot) * [math]::PI/180
            Ext ($a[0]+$rr*[math]::Cos($ang)) ($a[1]+$rr*[math]::Sin($ang))
          }
        }
        'TEXT' { $a=TX $e.px[0] $e.py[0]; Ext $a[0] $a[1] }
        'LWPOLYLINE' { for($k=0;$k -lt $e.px.Count;$k++){ $a=TX $e.px[$k] $e.py[$k]; Ext $a[0] $a[1] } }
        'SOLID' { $a=TX $e.px[0] $e.py[0]; Ext $a[0] $a[1]; $b=TX $e.x2 $e.y2; Ext $b[0] $b[1]; $c=TX $e.x3 $e.y3; Ext $c[0] $c[1] }
        'HATCH' { for($k=0;$k -lt $e.px.Count;$k++){ $a=TX $e.px[$k] $e.py[$k]; Ext $a[0] $a[1] } }
        'INSERT' {
          if ($blocos.ContainsKey($e.nome)) {
            $ix = [double]$e.px[0]; $iy = [double]$e.py[0]
            $a = TX $ix $iy
            $se = if ($e.e41) { [double]$e.e41 } else { 1.0 }
            $blkE = $blocos[$e.nome].ents
            $nOx = [double]$a[0]; $nOy = [double]$a[1]
            $nEsc = [double]$esc * $se
            $nRot = [double]$rot + $(if ($e.a1) { [double]$e.a1 } else { 0.0 })
            $nProf = [int]$prof + 1
            Percorre $blkE $nOx $nOy $nEsc $nRot $nProf
          }
        }
      }
    }
  }
  Percorre $ents 0 0 1.0 0 0
  $w = $script:maxx-$script:minx; $hh = $script:maxy-$script:miny
  "`n== EXTENSAO DO DESENHO =="
  "  X: {0:0.0} a {1:0.0} mm   ({2:0.0} mm)" -f $script:minx,$script:maxx,$w
  "  Y: {0:0.0} a {1:0.0} mm   ({2:0.0} mm)" -f $script:miny,$script:maxy,$hh

  $k = $Dpi/25.4
  $maxPx = 2600.0
  if (($w*$k) -gt $maxPx) { $k = $maxPx/$w }
  if (($hh*$k) -gt $maxPx) { $k = $maxPx/$hh }
  $PW=[int]($w*$k)+40; $PH=[int]($hh*$k)+40
  $bmp=New-Object System.Drawing.Bitmap($PW,$PH)
  $g=[System.Drawing.Graphics]::FromImage($bmp)
  $g.SmoothingMode='AntiAlias'; $g.TextRenderingHint='AntiAlias'; $g.Clear([System.Drawing.Color]::White)
  $aciRGB=@{1='#FF0000';2='#FFFF00';3='#00FF00';4='#00FFFF';5='#0000FF';6='#FF00FF';7='#000000';8='#808080';9='#C0C0C0';
            30='#FF7F00';40='#FFBF00';150='#007FFF';160='#0040FF';250='#333333';251='#5B5B5B';252='#848484';253='#ADADAD';254='#D6D6D6'}
  function Cor($e) {
    $c = if ($e.cor -and $e.cor -ne 256) { $e.cor } elseif ($e.lay -and $layers.ContainsKey($e.lay) -and $layers[$e.lay].cor) { $layers[$e.lay].cor } else { 7 }
    $hex = if ($aciRGB.ContainsKey([int]$c)) { $aciRGB[[int]$c] } else { '#000000' }
    $r=[Convert]::ToInt32($hex.Substring(1,2),16);$gg=[Convert]::ToInt32($hex.Substring(3,2),16);$b=[Convert]::ToInt32($hex.Substring(5,2),16)
    [System.Drawing.Color]::FromArgb($r,$gg,$b)
  }
  function Pena($e) {
    $lw = if ($e.lay -and $layers.ContainsKey($e.lay) -and $layers[$e.lay].lw) { $layers[$e.lay].lw } else { 25 }
    New-Object System.Drawing.Pen((Cor $e), [float]([math]::Max(($lw/100.0)*$k, 0.8)))
  }
  function PX2($x) { [float](($x - $script:minx)*$k + 20) }
  function PY2($y) { [float]($PH - (($y - $script:miny)*$k + 20)) }

  function Desenha($lista,$ox,$oy,$esc,$rot,$prof) {
    if ($prof -gt 6) { return }
    $cs=[math]::Cos($rot*[math]::PI/180); $sn=[math]::Sin($rot*[math]::PI/180)
    foreach ($e in $lista) {
      function T2($x,$y) { ,@( ($ox + (($x*$cs - $y*$sn)*$esc)), ($oy + (($x*$sn + $y*$cs)*$esc)) ) }
      switch ($e.t) {
        'LINE' { $p=Pena $e; $a=T2 $e.px[0] $e.py[0]; $b=T2 $e.x2 $e.y2; $g.DrawLine($p,(PX2 $a[0]),(PY2 $a[1]),(PX2 $b[0]),(PY2 $b[1])); $p.Dispose() }
        'CIRCLE' { $p=Pena $e; $a=T2 $e.px[0] $e.py[0]; $rr=[float]($e.r*$esc*$k); $g.DrawEllipse($p,(PX2 $a[0])-$rr,(PY2 $a[1])-$rr,$rr*2,$rr*2); $p.Dispose() }
        'ARC' {
          $p=Pena $e; $a=T2 $e.px[0] $e.py[0]; $rr=[float]($e.r*$esc*$k)
          $ini=[float](-($e.a2+$rot)); $var=[float]($e.a2-$e.a1); if($var -lt 0){$var+=360}
          $g.DrawArc($p,(PX2 $a[0])-$rr,(PY2 $a[1])-$rr,$rr*2,$rr*2,$ini,$var); $p.Dispose()
        }
        'LWPOLYLINE' {
          $p=Pena $e; $pts=@()
          for($k2=0;$k2 -lt $e.px.Count;$k2++){ $a=T2 $e.px[$k2] $e.py[$k2]; $pts+=(New-Object System.Drawing.PointF((PX2 $a[0]),(PY2 $a[1]))) }
          if($pts.Count -ge 2){ if($e.f70 -band 1){$g.DrawPolygon($p,[System.Drawing.PointF[]]$pts)}else{$g.DrawLines($p,[System.Drawing.PointF[]]$pts)} }
          $p.Dispose()
        }
        'SOLID' {
          $br=New-Object System.Drawing.SolidBrush((Cor $e))
          $a=T2 $e.px[0] $e.py[0]; $b=T2 $e.x2 $e.y2; $c=T2 $e.x3 $e.y3; $d=T2 $e.x4 $e.y4
          $pts=@((New-Object System.Drawing.PointF((PX2 $a[0]),(PY2 $a[1]))),(New-Object System.Drawing.PointF((PX2 $b[0]),(PY2 $b[1]))),
                 (New-Object System.Drawing.PointF((PX2 $d[0]),(PY2 $d[1]))),(New-Object System.Drawing.PointF((PX2 $c[0]),(PY2 $c[1]))))
          $g.FillPolygon($br,[System.Drawing.PointF[]]$pts); $br.Dispose()
        }
        'HATCH' {
          $br=New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(70,(Cor $e)))
          $pts=@(); for($k2=0;$k2 -lt $e.px.Count;$k2++){ $a=T2 $e.px[$k2] $e.py[$k2]; $pts+=(New-Object System.Drawing.PointF((PX2 $a[0]),(PY2 $a[1]))) }
          if($pts.Count -ge 3){ $g.FillPolygon($br,[System.Drawing.PointF[]]$pts) }
          $br.Dispose()
        }
        'TEXT' {
          $a=T2 $e.px[0] $e.py[0]
          $fs=[float]($e.h40*$esc*$k*0.78); if($fs -lt 1){$fs=1}
          $fnt=New-Object System.Drawing.Font('Arial',$fs,[System.Drawing.GraphicsUnit]::Pixel)
          $br=New-Object System.Drawing.SolidBrush((Cor $e))
          $sz=$g.MeasureString($e.s,$fnt)
          $dx = switch ($e.f72) { 1 { -$sz.Width/2 } 2 { -$sz.Width } default { 0 } }
          $st=$g.Save(); $g.TranslateTransform((PX2 $a[0]),(PY2 $a[1]))
          if($e.a1){$g.RotateTransform([float](-$e.a1))}
          $g.DrawString($e.s,$fnt,$br,[float]$dx,[float](-$sz.Height*0.85)); $g.Restore($st)
          $fnt.Dispose();$br.Dispose()
        }
        'INSERT' {
          if ($blocos.ContainsKey($e.nome)) {
            $ix = [double]$e.px[0]; $iy = [double]$e.py[0]
            $a = T2 $ix $iy
            $se = if ($e.e41) { [double]$e.e41 } else { 1.0 }
            $blkE = $blocos[$e.nome].ents
            $nOx = [double]$a[0]; $nOy = [double]$a[1]
            $nEsc = [double]$esc * $se
            $nRot = [double]$rot + $(if ($e.a1) { [double]$e.a1 } else { 0.0 })
            $nProf = [int]$prof + 1
            Desenha $blkE $nOx $nOy $nEsc $nRot $nProf
          }
        }
      }
    }
  }
  Desenha $ents 0 0 1.0 0 0
  $g.Dispose(); $bmp.Save($Png,[System.Drawing.Imaging.ImageFormat]::Png); $bmp.Dispose()
  "`n  render de conferencia -> $Png  ($PW x $PH px)"
}
