# ============================================================================
# DXF -> PDF VETORIAL no tamanho exato da folha (pronto para plotar).
# Le o DXF, resolve os blocos e emite PDF pelo canvas. Monocromatico, com as
# espessuras de pena vindas da tabela de camadas (codigo 370).
# Uso: dxf_para_pdf.ps1 -Dxf <arq> -Pdf <arq> [-LarguraMM 594] [-AlturaMM 420] [-Escala 50]
# ============================================================================
param(
  [Parameter(Mandatory=$true)][string]$Dxf,
  [Parameter(Mandatory=$true)][string]$Pdf,
  [double]$LarguraMM = 594.0,
  [double]$AlturaMM  = 420.0,
  [double]$Escala    = 50.0,
  [string]$Png       = '',
  [double]$Dpi       = 150.0
)
$ErrorActionPreference='Stop'
$base = Split-Path -Parent $MyInvocation.MyCommand.Path
. "$base\lib_canvas.ps1"
. "$base\lib_canvas_pdf_dxf.ps1"

$linhas = [System.IO.File]::ReadAllLines($Dxf, [System.Text.Encoding]::UTF8)
$pares = New-Object System.Collections.ArrayList
for ($i=0; $i -lt $linhas.Count-1; $i+=2) { [void]$pares.Add(@([int]$linhas[$i].Trim(), $linhas[$i+1])) }

$layers=@{}; $blocos=@{}; $ents=New-Object System.Collections.ArrayList
$sec=''; $tabela=''; $ent=$null; $script:blocoAtual=$null

function Fecha($e) {
  if ($null -eq $e) { return }
  if ($e._tab) { return }
  if ($script:blocoAtual -and $script:blocoAtual -ne '__p__') { [void]$blocos[$script:blocoAtual].ents.Add($e) }
  elseif ($sec -eq 'ENTITIES') { [void]$ents.Add($e) }
}

for ($i=0; $i -lt $pares.Count; $i++) {
  $cod=$pares[$i][0]; $val=$pares[$i][1]
  if ($cod -eq 0) {
    Fecha $ent; $ent=$null
    switch ($val) {
      'SECTION' { $sec=$pares[$i+1][1] }
      'ENDSEC'  { $sec=''; $tabela='' }
      'TABLE'   { $tabela=$pares[$i+1][1] }
      'ENDTAB'  { $tabela='' }
      'BLOCK'   { $script:blocoAtual='__p__' }
      'ENDBLK'  { $script:blocoAtual=$null }
      'EOF'     { }
      default {
        if ($sec -eq 'TABLES')      { $ent=@{t=$val; _tab=$tabela} }
        elseif ($sec -eq 'BLOCKS' -or $sec -eq 'ENTITIES') { $ent=@{t=$val} }
        else { $ent=$null }
      }
    }
    continue
  }
  if ($null -eq $ent) {
    if ($script:blocoAtual -eq '__p__' -and $cod -eq 2) {
      $script:blocoAtual=$val
      if (-not $blocos.ContainsKey($val)) { $blocos[$val]=@{ents=(New-Object System.Collections.ArrayList)} }
    }
    continue
  }
  switch ($cod) {
    2   { $ent.nome=$val }
    8   { $ent.lay=$val }
    1   { $ent.s=$val }
    6   { $ent.lt=$val }
    62  { $ent.cor=[int]$val }
    370 { $ent.lw=[int]$val }
    40  { $ent.r=[double]$val; $ent.h40=[double]$val }
    41  { $ent.e41=[double]$val }
    50  { $ent.a1=[double]$val }
    51  { $ent.a2=[double]$val }
    70  { $ent.f70=[int]$val }
    72  { $ent.f72=[int]$val }
    93  { $ent.Remove('px'); $ent.Remove('py') }
    10  { if(-not $ent.ContainsKey('px')){$ent.px=New-Object System.Collections.ArrayList}; [void]$ent.px.Add([double]$val) }
    20  { if(-not $ent.ContainsKey('py')){$ent.py=New-Object System.Collections.ArrayList}; [void]$ent.py.Add([double]$val) }
    11  { $ent.x2=[double]$val }
    21  { $ent.y2=[double]$val }
    12  { $ent.x3=[double]$val }
    22  { $ent.y3=[double]$val }
    13  { $ent.x4=[double]$val }
    23  { $ent.y4=[double]$val }
  }
  if ($sec -eq 'TABLES' -and $ent.t -eq 'LAYER' -and $ent.nome) { $layers[$ent.nome]=$ent }
}
Fecha $ent

# ------------------------------------------------------- modelo -> papel
function MX2([double]$x) { $x / $Escala }
function MY2([double]$y) { $AlturaMM - ($y / $Escala) }
function Esp($e) {
  $lw = if ($e.lay -and $layers.ContainsKey($e.lay) -and $layers[$e.lay].lw) { [double]$layers[$e.lay].lw } else { 25.0 }
  return [math]::Max($lw/100.0, 0.05)
}

C_Novo
function Emite($lista,[double]$ox,[double]$oy,[double]$esc,[double]$rot,[int]$prof) {
  if ($prof -gt 6) { return }
  $cs=[math]::Cos($rot*[math]::PI/180); $sn=[math]::Sin($rot*[math]::PI/180)
  foreach ($e in $lista) {
    function TR([double]$x,[double]$y) { ,@( ($ox + (($x*$cs - $y*$sn)*$esc)), ($oy + (($x*$sn + $y*$cs)*$esc)) ) }
    $w = Esp $e
    switch ($e.t) {
      'LINE' {
        $a=TR $e.px[0] $e.py[0]; $b=TR $e.x2 $e.y2
        C_Line (MX2 $a[0]) (MY2 $a[1]) (MX2 $b[0]) (MY2 $b[1]) '#000000' $w $(if($e.lt -eq 'TRACEJADA'){'d'}else{$null})
      }
      'CIRCLE' { $a=TR $e.px[0] $e.py[0]; C_Circle (MX2 $a[0]) (MY2 $a[1]) (($e.r*$esc)/$Escala) $null '#000000' $w }
      'ARC' {
        $a=TR $e.px[0] $e.py[0]; $rr=($e.r*$esc)/$Escala
        $a1=[double]$e.a1+$rot; $a2=[double]$e.a2+$rot
        $sp=$a2-$a1; if($sp -lt 0){$sp+=360}
        $pts=@(); $n=[math]::Max(6,[int]($sp/6))
        for($q=0;$q -le $n;$q++){
          $ang=($a1+$sp*$q/$n)*[math]::PI/180
          $pts += ,@( ((MX2 $a[0]) + $rr*[math]::Cos($ang)), ((MY2 $a[1]) - $rr*[math]::Sin($ang)) )
        }
        C_Poly $pts $null '#000000' $w $false
      }
      'LWPOLYLINE' {
        $pts=@()
        for($k=0;$k -lt $e.px.Count;$k++){ $a=TR $e.px[$k] $e.py[$k]; $pts += ,@((MX2 $a[0]),(MY2 $a[1])) }
        if($pts.Count -ge 2){ C_Poly $pts $null '#000000' $w ([bool]($e.f70 -band 1)) }
      }
      'SOLID' {
        $a=TR $e.px[0] $e.py[0]; $b=TR $e.x2 $e.y2; $c=TR $e.x3 $e.y3; $d=TR $e.x4 $e.y4
        C_Poly @(@((MX2 $a[0]),(MY2 $a[1])), @((MX2 $b[0]),(MY2 $b[1])), @((MX2 $d[0]),(MY2 $d[1])), @((MX2 $c[0]),(MY2 $c[1]))) '#000000' '#000000' 0.05 $true
      }
      'HATCH' {
        # hachura ANSI31 desenhada como linhas inclinadas a 45 graus dentro do contorno
        if ($e.px -and $e.px.Count -ge 3) {
          $xs=@(); $ys=@()
          for($k=0;$k -lt $e.px.Count;$k++){ $a=TR $e.px[$k] $e.py[$k]; $xs+=(MX2 $a[0]); $ys+=(MY2 $a[1]) }
          $x0=($xs|Measure-Object -Minimum).Minimum; $x1=($xs|Measure-Object -Maximum).Maximum
          $y0=($ys|Measure-Object -Minimum).Minimum; $y1=($ys|Measure-Object -Maximum).Maximum
          $passo=1.1
          $d=$x1-$x0+$y1-$y0
          for($t=0.0; $t -lt $d; $t+=$passo){
            $ax=$x0+$t; $ay=$y0; $bx=$x0; $by=$y0+$t
            if($ax -gt $x1){ $ay=$y0+($ax-$x1); $ax=$x1 }
            if($by -gt $y1){ $bx=$x0+($by-$y1); $by=$y1 }
            if($ay -le $y1 -and $bx -le $x1){ C_Line $ax $ay $bx $by '#000000' 0.13 }
          }
        }
      }
      'TEXT' {
        $a=TR $e.px[0] $e.py[0]
        $anc = switch ($e.f72) { 1 {'middle'} 2 {'end'} default {'start'} }
        $alt = ($e.h40*$esc)/$Escala
        C_Text (MX2 $a[0]) (MY2 $a[1]) $e.s $alt $anc '#000000' $false (-([double]$(if($e.a1){$e.a1}else{0})+$rot))
      }
      'INSERT' {
        if ($blocos.ContainsKey($e.nome)) {
          $ix=[double]$e.px[0]; $iy=[double]$e.py[0]
          $a=TR $ix $iy
          $se = if ($e.e41) { [double]$e.e41 } else { 1.0 }
          $bl=$blocos[$e.nome].ents
          $nox=[double]$a[0]; $noy=[double]$a[1]
          $nes=[double]$esc*$se
          $nro=[double]$rot + $(if($e.a1){[double]$e.a1}else{0.0})
          $npr=[int]$prof+1
          Emite $bl $nox $noy $nes $nro $npr
        }
      }
    }
  }
}
Emite $ents 0 0 1.0 0 0
C_SalvarPDF $Pdf $LarguraMM $AlturaMM
if ($Png) { C_SalvarPNG $Png $LarguraMM $AlturaMM $Dpi }
"PDF gerado: $Pdf  ($LarguraMM x $AlturaMM mm, $(C_Count) primitivas)"
