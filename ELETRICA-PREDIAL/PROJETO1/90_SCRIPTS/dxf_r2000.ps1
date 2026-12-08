# ============================================================================
# ESCRITOR DXF R2000 (AC1015)
# Suporta: LAYER com espessura de pena, LTYPE, STYLE, BLOCKS + INSERT,
#          LINE, LWPOLYLINE, CIRCLE, ARC, TEXT, SOLID, HATCH.
# Tudo em MILIMETROS no model space.
#
# Em R2000 toda entidade precisa de HANDLE (5) e OWNER (330), e dos marcadores
# de subclasse (100). O arquivo e montado em memoria e so entao serializado.
# ============================================================================

$script:hSeed = 0x100
function _NovoH { $script:hSeed++; return ('{0:X}' -f $script:hSeed) }

$script:DOC = $null

function DXF_Novo {
  $script:__dxfAlvo = $null
  $script:hSeed = 0x100
  $script:DOC = [ordered]@{
    layers   = [ordered]@{}      # nome -> @{cor; lw; ltype}
    ltypes   = [ordered]@{}      # nome -> @{desc; padrao=@()}
    styles   = [ordered]@{}      # nome -> @{fonte; larg}
    blocos   = [ordered]@{}      # nome -> @{ents=@(); base=@(0,0)}
    ents     = New-Object System.Collections.ArrayList
    hLayer   = @{}; hLtype = @{}; hStyle = @{}; hBlkRec = @{}
  }
  DXF_Ltype 'CONTINUOUS' 'Solido' @()
  DXF_Ltype 'TRACEJADA'  '__ __ __ __' @(6.0,-3.0)
  DXF_Ltype 'TRACO_PONTO' '__ . __ . __' @(12.0,-3.0,0.0,-3.0)
  DXF_Estilo 'ISOCP' 'isocp.shx' 0.85
  DXF_Estilo 'PADRAO' 'romans.shx' 0.9
}

function DXF_Camada([string]$nome,[int]$cor,[int]$lw=25,[string]$ltype='CONTINUOUS') {
  # lw em centesimos de mm (25 = 0,25 mm), conforme codigo 370 do DXF
  $script:DOC.layers[$nome] = @{cor=$cor; lw=$lw; ltype=$ltype}
}
function DXF_Ltype([string]$nome,[string]$desc,$padrao) {
  $script:DOC.ltypes[$nome] = @{desc=$desc; padrao=@($padrao)}
}
function DXF_Estilo([string]$nome,[string]$fonte,[double]$larg=1.0) {
  $script:DOC.styles[$nome] = @{fonte=$fonte; larg=$larg}
}

# ---------------------------------------------------------------- blocos
function DXF_BlocoIni([string]$nome,[double]$bx=0,[double]$by=0) {
  $script:DOC.blocos[$nome] = @{ents=(New-Object System.Collections.ArrayList); base=@($bx,$by)}
  $script:__dxfAlvo = $script:DOC.blocos[$nome].ents
}
function DXF_BlocoFim { $script:__dxfAlvo = $null }
function _Add($e) {
  if ($null -ne $script:__dxfAlvo) { [void]$script:__dxfAlvo.Add($e) } else { [void]$script:DOC.ents.Add($e) }
}

# ---------------------------------------------------------------- entidades
function DXF_Linha([double]$x1,[double]$y1,[double]$x2,[double]$y2,[string]$lay='0',[int]$cor=256,[string]$lt='BYLAYER') {
  _Add @{t='LINE'; x1=$x1;y1=$y1;x2=$x2;y2=$y2; lay=$lay; cor=$cor; lt=$lt}
}
function DXF_Circulo([double]$cx,[double]$cy,[double]$r,[string]$lay='0',[int]$cor=256,[string]$lt='BYLAYER') {
  _Add @{t='CIRCLE'; cx=$cx;cy=$cy;r=$r; lay=$lay; cor=$cor; lt=$lt}
}
# angulos em GRAUS, sentido anti-horario, de a1 para a2
function DXF_Arco([double]$cx,[double]$cy,[double]$r,[double]$a1,[double]$a2,[string]$lay='0',[int]$cor=256,[string]$lt='BYLAYER') {
  _Add @{t='ARC'; cx=$cx;cy=$cy;r=$r;a1=$a1;a2=$a2; lay=$lay; cor=$cor; lt=$lt}
}
# pts = @(@(x,y),...)
function DXF_Poli($pts,[string]$lay='0',[bool]$fechada=$false,[int]$cor=256,[double]$esp=0,[string]$lt='BYLAYER') {
  _Add @{t='LWPOLYLINE'; pts=@($pts); fech=$fechada; lay=$lay; cor=$cor; esp=$esp; lt=$lt}
}
function DXF_Texto([double]$x,[double]$y,[string]$txt,[double]$h,[string]$lay='0',[string]$just='L',[double]$rot=0,[int]$cor=256,[string]$estilo='PADRAO') {
  _Add @{t='TEXT'; x=$x;y=$y;s=$txt;h=$h;lay=$lay;just=$just;rot=$rot;cor=$cor;est=$estilo}
}
function DXF_Solido([double]$x1,[double]$y1,[double]$x2,[double]$y2,[double]$x3,[double]$y3,[double]$x4,[double]$y4,[string]$lay='0',[int]$cor=256) {
  _Add @{t='SOLID'; p=@($x1,$y1,$x2,$y2,$x3,$y3,$x4,$y4); lay=$lay; cor=$cor}
}
function DXF_Insere([string]$bloco,[double]$x,[double]$y,[double]$esc=1.0,[double]$rot=0,[string]$lay='0',[int]$cor=256) {
  _Add @{t='INSERT'; blk=$bloco; x=$x;y=$y;esc=$esc;rot=$rot; lay=$lay; cor=$cor}
}
# contorno = @(@(x,y),...) fechado; padrao: 'SOLID' ou nome de hachura (ANSI31 etc.)
function DXF_Hachura($contorno,[string]$lay='0',[string]$padrao='ANSI31',[double]$escala=1.0,[double]$ang=0,[int]$cor=256,[bool]$solida=$false) {
  _Add @{t='HATCH'; pts=@($contorno); lay=$lay; pad=$padrao; esc=$escala; ang=$ang; cor=$cor; solida=$solida}
}

# ============================================================== serializacao
function _G($sb,$cod,$val) {
  if ($val -is [double] -or $val -is [single] -or $val -is [decimal]) { $val = ([double]$val).ToString('0.########', $script:INV) }
  [void]$sb.AppendLine([string]$cod); [void]$sb.AppendLine([string]$val)
}
# IMPORTANTE: o operador -f usa a CULTURA LOCAL (pt-BR escreve virgula decimal).
# DXF exige ponto. Toda formatacao numerica aqui passa pela cultura invariante.
$script:INV = [System.Globalization.CultureInfo]::InvariantCulture
function _Num($v) { ([double]$v).ToString('0.########', $script:INV) }

function _EscreveEnt($sb,$e,$ownerH) {
  $h = _NovoH
  switch ($e.t) {
    'LINE' {
      _G $sb 0 'LINE'; _G $sb 5 $h; _G $sb 330 $ownerH
      _G $sb 100 'AcDbEntity'; _G $sb 8 $e.lay
      if ($e.cor -ne 256) { _G $sb 62 $e.cor }
      if ($e.lt -ne 'BYLAYER') { _G $sb 6 $e.lt }
      _G $sb 100 'AcDbLine'
      _G $sb 10 (_Num $e.x1); _G $sb 20 (_Num $e.y1); _G $sb 30 '0.0'
      _G $sb 11 (_Num $e.x2); _G $sb 21 (_Num $e.y2); _G $sb 31 '0.0'
    }
    'CIRCLE' {
      _G $sb 0 'CIRCLE'; _G $sb 5 $h; _G $sb 330 $ownerH
      _G $sb 100 'AcDbEntity'; _G $sb 8 $e.lay
      if ($e.cor -ne 256) { _G $sb 62 $e.cor }
      if ($e.lt -ne 'BYLAYER') { _G $sb 6 $e.lt }
      _G $sb 100 'AcDbCircle'
      _G $sb 10 (_Num $e.cx); _G $sb 20 (_Num $e.cy); _G $sb 30 '0.0'; _G $sb 40 (_Num $e.r)
    }
    'ARC' {
      _G $sb 0 'ARC'; _G $sb 5 $h; _G $sb 330 $ownerH
      _G $sb 100 'AcDbEntity'; _G $sb 8 $e.lay
      if ($e.cor -ne 256) { _G $sb 62 $e.cor }
      if ($e.lt -ne 'BYLAYER') { _G $sb 6 $e.lt }
      _G $sb 100 'AcDbCircle'
      _G $sb 10 (_Num $e.cx); _G $sb 20 (_Num $e.cy); _G $sb 30 '0.0'; _G $sb 40 (_Num $e.r)
      _G $sb 100 'AcDbArc'
      _G $sb 50 (_Num $e.a1); _G $sb 51 (_Num $e.a2)
    }
    'LWPOLYLINE' {
      _G $sb 0 'LWPOLYLINE'; _G $sb 5 $h; _G $sb 330 $ownerH
      _G $sb 100 'AcDbEntity'; _G $sb 8 $e.lay
      if ($e.cor -ne 256) { _G $sb 62 $e.cor }
      if ($e.lt -ne 'BYLAYER') { _G $sb 6 $e.lt }
      _G $sb 100 'AcDbPolyline'
      _G $sb 90 $e.pts.Count
      _G $sb 70 $(if ($e.fech) { 1 } else { 0 })
      if ($e.esp -gt 0) { _G $sb 43 (_Num $e.esp) }
      foreach ($p in $e.pts) { _G $sb 10 (_Num $p[0]); _G $sb 20 (_Num $p[1]) }
    }
    'TEXT' {
      $jh = switch ($e.just) { 'L' {0} 'C' {1} 'R' {2} 'M' {1} default {0} }
      $jv = switch ($e.just) { 'M' {2} default {0} }
      _G $sb 0 'TEXT'; _G $sb 5 $h; _G $sb 330 $ownerH
      _G $sb 100 'AcDbEntity'; _G $sb 8 $e.lay
      if ($e.cor -ne 256) { _G $sb 62 $e.cor }
      _G $sb 100 'AcDbText'
      _G $sb 10 (_Num $e.x); _G $sb 20 (_Num $e.y); _G $sb 30 '0.0'
      _G $sb 40 (_Num $e.h)
      _G $sb 1 $e.s
      if ($e.rot -ne 0) { _G $sb 50 (_Num $e.rot) }
      _G $sb 7 $e.est
      if ($jh -ne 0) { _G $sb 72 $jh }
      if ($jh -ne 0 -or $jv -ne 0) { _G $sb 11 (_Num $e.x); _G $sb 21 (_Num $e.y); _G $sb 31 '0.0' }
      _G $sb 100 'AcDbText'
      if ($jv -ne 0) { _G $sb 73 $jv }
    }
    'SOLID' {
      _G $sb 0 'SOLID'; _G $sb 5 $h; _G $sb 330 $ownerH
      _G $sb 100 'AcDbEntity'; _G $sb 8 $e.lay
      if ($e.cor -ne 256) { _G $sb 62 $e.cor }
      _G $sb 100 'AcDbTrace'
      _G $sb 10 (_Num $e.p[0]); _G $sb 20 (_Num $e.p[1]); _G $sb 30 '0.0'
      _G $sb 11 (_Num $e.p[2]); _G $sb 21 (_Num $e.p[3]); _G $sb 31 '0.0'
      _G $sb 12 (_Num $e.p[4]); _G $sb 22 (_Num $e.p[5]); _G $sb 32 '0.0'
      _G $sb 13 (_Num $e.p[6]); _G $sb 23 (_Num $e.p[7]); _G $sb 33 '0.0'
    }
    'INSERT' {
      _G $sb 0 'INSERT'; _G $sb 5 $h; _G $sb 330 $ownerH
      _G $sb 100 'AcDbEntity'; _G $sb 8 $e.lay
      if ($e.cor -ne 256) { _G $sb 62 $e.cor }
      _G $sb 100 'AcDbBlockReference'
      _G $sb 2 $e.blk
      _G $sb 10 (_Num $e.x); _G $sb 20 (_Num $e.y); _G $sb 30 '0.0'
      _G $sb 41 (_Num $e.esc); _G $sb 42 (_Num $e.esc); _G $sb 43 (_Num $e.esc)
      if ($e.rot -ne 0) { _G $sb 50 (_Num $e.rot) }
    }
    'HATCH' {
      _G $sb 0 'HATCH'; _G $sb 5 $h; _G $sb 330 $ownerH
      _G $sb 100 'AcDbEntity'; _G $sb 8 $e.lay
      if ($e.cor -ne 256) { _G $sb 62 $e.cor }
      _G $sb 100 'AcDbHatch'
      _G $sb 10 '0.0'; _G $sb 20 '0.0'; _G $sb 30 '0.0'     # ponto de elevacao
      _G $sb 210 '0.0'; _G $sb 220 '0.0'; _G $sb 230 '1.0'  # normal
      _G $sb 2 $(if ($e.solida) { 'SOLID' } else { $e.pad })
      _G $sb 70 $(if ($e.solida) { 1 } else { 0 })          # 1 = solida
      _G $sb 71 0                                            # nao associativa
      _G $sb 91 1                                            # 1 contorno
      _G $sb 92 7                                            # externo + poliliinha
      _G $sb 72 1                                            # tem bulge? 1 = e polilinha
      _G $sb 73 1                                            # fechado
      _G $sb 93 $e.pts.Count
      foreach ($p in $e.pts) { _G $sb 10 (_Num $p[0]); _G $sb 20 (_Num $p[1]) }
      _G $sb 97 0                                            # 0 arestas-fonte
      _G $sb 75 1                                            # estilo: normal
      _G $sb 76 1                                            # padrao predefinido
      if (-not $e.solida) {
        _G $sb 52 (_Num $e.ang); _G $sb 41 (_Num $e.esc); _G $sb 77 0
        _G $sb 78 1                                          # 1 linha de definicao
        $ang = [double]$e.ang + 45.0
        _G $sb 53 (_Num $ang); _G $sb 43 '0.0'; _G $sb 44 '0.0'
        _G $sb 45 (_Num (-3.175*$e.esc)); _G $sb 46 (_Num (3.175*$e.esc)); _G $sb 79 0
      }
      _G $sb 98 0                                            # 0 pontos-semente
    }
  }
}

function DXF_Salvar([string]$caminho) {
  $sb = New-Object System.Text.StringBuilder
  $script:hSeed = 0x100

  # handles fixos das estruturas obrigatorias
  $hBlkRecTbl=_NovoH; $hLayerTbl=_NovoH; $hStyleTbl=_NovoH; $hLtypeTbl=_NovoH
  $hViewTbl=_NovoH; $hUcsTbl=_NovoH; $hAppIdTbl=_NovoH; $hDimTbl=_NovoH; $hVportTbl=_NovoH
  $hMS=_NovoH; $hPS=_NovoH            # BLOCK_RECORD do model/paper space
  $hDictRaiz=_NovoH

  foreach ($n in $script:DOC.ltypes.Keys) { $script:DOC.hLtype[$n] = _NovoH }
  foreach ($n in $script:DOC.layers.Keys) { $script:DOC.hLayer[$n] = _NovoH }
  foreach ($n in $script:DOC.styles.Keys) { $script:DOC.hStyle[$n] = _NovoH }
  foreach ($n in $script:DOC.blocos.Keys) { $script:DOC.hBlkRec[$n] = _NovoH }

  # ---------------- HEADER ----------------
  _G $sb 0 'SECTION'; _G $sb 2 'HEADER'
  _G $sb 9 '$ACADVER';  _G $sb 1 'AC1015'
  _G $sb 9 '$HANDSEED'; _G $sb 5 'FFFFF'
  _G $sb 9 '$INSUNITS'; _G $sb 70 4          # 4 = milimetros
  _G $sb 9 '$LUNITS';   _G $sb 70 2
  _G $sb 9 '$LUPREC';   _G $sb 70 2
  _G $sb 9 '$LTSCALE';  _G $sb 40 '10.0'
  _G $sb 9 '$LWDISPLAY';_G $sb 290 1         # mostrar espessura de pena
  _G $sb 9 '$MEASUREMENT'; _G $sb 70 1       # metrico
  _G $sb 9 '$PDMODE';   _G $sb 70 0
  _G $sb 9 '$EXTMIN';   _G $sb 10 '0.0'; _G $sb 20 '0.0'; _G $sb 30 '0.0'
  _G $sb 9 '$EXTMAX';   _G $sb 10 '30000.0'; _G $sb 20 '21000.0'; _G $sb 30 '0.0'
  _G $sb 0 'ENDSEC'

  # ---------------- TABLES ----------------
  _G $sb 0 'SECTION'; _G $sb 2 'TABLES'

  # VPORT
  _G $sb 0 'TABLE'; _G $sb 2 'VPORT'; _G $sb 5 $hVportTbl; _G $sb 330 '0'
  _G $sb 100 'AcDbSymbolTable'; _G $sb 70 1
  $h=_NovoH
  _G $sb 0 'VPORT'; _G $sb 5 $h; _G $sb 330 $hVportTbl
  _G $sb 100 'AcDbSymbolTableRecord'; _G $sb 100 'AcDbViewportTableRecord'
  _G $sb 2 '*Active'; _G $sb 70 0
  _G $sb 10 '0.0'; _G $sb 20 '0.0'; _G $sb 11 '1.0'; _G $sb 21 '1.0'
  _G $sb 12 '15000.0'; _G $sb 22 '10500.0'
  _G $sb 13 '0.0'; _G $sb 23 '0.0'; _G $sb 14 '10.0'; _G $sb 24 '10.0'
  _G $sb 15 '10.0'; _G $sb 25 '10.0'; _G $sb 16 '0.0'; _G $sb 26 '0.0'; _G $sb 36 '1.0'
  _G $sb 17 '0.0'; _G $sb 27 '0.0'; _G $sb 37 '0.0'
  _G $sb 40 '22000.0'; _G $sb 41 '1.5'; _G $sb 42 '50.0'; _G $sb 43 '0.0'; _G $sb 44 '0.0'
  _G $sb 50 '0.0'; _G $sb 51 '0.0'; _G $sb 71 0; _G $sb 72 100; _G $sb 73 1
  _G $sb 74 3; _G $sb 75 0; _G $sb 76 0; _G $sb 77 0; _G $sb 78 0
  _G $sb 0 'ENDTAB'

  # LTYPE
  _G $sb 0 'TABLE'; _G $sb 2 'LTYPE'; _G $sb 5 $hLtypeTbl; _G $sb 330 '0'
  _G $sb 100 'AcDbSymbolTable'; _G $sb 70 $script:DOC.ltypes.Count
  foreach ($n in $script:DOC.ltypes.Keys) {
    $lt = $script:DOC.ltypes[$n]
    _G $sb 0 'LTYPE'; _G $sb 5 $script:DOC.hLtype[$n]; _G $sb 330 $hLtypeTbl
    _G $sb 100 'AcDbSymbolTableRecord'; _G $sb 100 'AcDbLinetypeTableRecord'
    _G $sb 2 $n; _G $sb 70 0; _G $sb 3 $lt.desc; _G $sb 72 65
    _G $sb 73 $lt.padrao.Count
    $tot = 0.0; foreach ($p in $lt.padrao) { $tot += [math]::Abs([double]$p) }
    _G $sb 40 (_Num $tot)
    foreach ($p in $lt.padrao) { _G $sb 49 (_Num $p); _G $sb 74 0 }
  }
  _G $sb 0 'ENDTAB'

  # LAYER
  _G $sb 0 'TABLE'; _G $sb 2 'LAYER'; _G $sb 5 $hLayerTbl; _G $sb 330 '0'
  _G $sb 100 'AcDbSymbolTable'; _G $sb 70 ($script:DOC.layers.Count+1)
  $h=_NovoH
  _G $sb 0 'LAYER'; _G $sb 5 $h; _G $sb 330 $hLayerTbl
  _G $sb 100 'AcDbSymbolTableRecord'; _G $sb 100 'AcDbLayerTableRecord'
  _G $sb 2 '0'; _G $sb 70 0; _G $sb 62 7; _G $sb 6 'CONTINUOUS'; _G $sb 370 25; _G $sb 390 'F'
  foreach ($n in $script:DOC.layers.Keys) {
    $l = $script:DOC.layers[$n]
    _G $sb 0 'LAYER'; _G $sb 5 $script:DOC.hLayer[$n]; _G $sb 330 $hLayerTbl
    _G $sb 100 'AcDbSymbolTableRecord'; _G $sb 100 'AcDbLayerTableRecord'
    _G $sb 2 $n; _G $sb 70 0; _G $sb 62 $l.cor; _G $sb 6 $l.ltype; _G $sb 370 $l.lw; _G $sb 390 'F'
  }
  _G $sb 0 'ENDTAB'

  # STYLE
  _G $sb 0 'TABLE'; _G $sb 2 'STYLE'; _G $sb 5 $hStyleTbl; _G $sb 330 '0'
  _G $sb 100 'AcDbSymbolTable'; _G $sb 70 ($script:DOC.styles.Count+1)
  $h=_NovoH
  _G $sb 0 'STYLE'; _G $sb 5 $h; _G $sb 330 $hStyleTbl
  _G $sb 100 'AcDbSymbolTableRecord'; _G $sb 100 'AcDbTextStyleTableRecord'
  _G $sb 2 'Standard'; _G $sb 70 0; _G $sb 40 '0.0'; _G $sb 41 '1.0'; _G $sb 50 '0.0'
  _G $sb 71 0; _G $sb 42 '2.5'; _G $sb 3 'txt'; _G $sb 4 ''
  foreach ($n in $script:DOC.styles.Keys) {
    $s = $script:DOC.styles[$n]
    _G $sb 0 'STYLE'; _G $sb 5 $script:DOC.hStyle[$n]; _G $sb 330 $hStyleTbl
    _G $sb 100 'AcDbSymbolTableRecord'; _G $sb 100 'AcDbTextStyleTableRecord'
    _G $sb 2 $n; _G $sb 70 0; _G $sb 40 '0.0'; _G $sb 41 (_Num $s.larg); _G $sb 50 '0.0'
    _G $sb 71 0; _G $sb 42 '2.5'; _G $sb 3 $s.fonte; _G $sb 4 ''
  }
  _G $sb 0 'ENDTAB'

  # VIEW / UCS / APPID / DIMSTYLE (minimas)
  _G $sb 0 'TABLE'; _G $sb 2 'VIEW'; _G $sb 5 $hViewTbl; _G $sb 330 '0'
  _G $sb 100 'AcDbSymbolTable'; _G $sb 70 0; _G $sb 0 'ENDTAB'
  _G $sb 0 'TABLE'; _G $sb 2 'UCS'; _G $sb 5 $hUcsTbl; _G $sb 330 '0'
  _G $sb 100 'AcDbSymbolTable'; _G $sb 70 0; _G $sb 0 'ENDTAB'
  _G $sb 0 'TABLE'; _G $sb 2 'APPID'; _G $sb 5 $hAppIdTbl; _G $sb 330 '0'
  _G $sb 100 'AcDbSymbolTable'; _G $sb 70 1
  $h=_NovoH
  _G $sb 0 'APPID'; _G $sb 5 $h; _G $sb 330 $hAppIdTbl
  _G $sb 100 'AcDbSymbolTableRecord'; _G $sb 100 'AcDbRegAppTableRecord'
  _G $sb 2 'ACAD'; _G $sb 70 0
  _G $sb 0 'ENDTAB'
  _G $sb 0 'TABLE'; _G $sb 2 'DIMSTYLE'; _G $sb 5 $hDimTbl; _G $sb 330 '0'
  _G $sb 100 'AcDbSymbolTable'; _G $sb 70 1; _G $sb 100 'AcDbDimStyleTable'; _G $sb 71 0
  $h=_NovoH
  _G $sb 0 'DIMSTYLE'; _G $sb 105 $h; _G $sb 330 $hDimTbl
  _G $sb 100 'AcDbSymbolTableRecord'; _G $sb 100 'AcDbDimStyleTableRecord'
  _G $sb 2 'Standard'; _G $sb 70 0
  _G $sb 0 'ENDTAB'

  # BLOCK_RECORD
  _G $sb 0 'TABLE'; _G $sb 2 'BLOCK_RECORD'; _G $sb 5 $hBlkRecTbl; _G $sb 330 '0'
  _G $sb 100 'AcDbSymbolTable'; _G $sb 70 ($script:DOC.blocos.Count+2)
  _G $sb 0 'BLOCK_RECORD'; _G $sb 5 $hMS; _G $sb 330 $hBlkRecTbl
  _G $sb 100 'AcDbSymbolTableRecord'; _G $sb 100 'AcDbBlockTableRecord'; _G $sb 2 '*Model_Space'; _G $sb 70 0
  _G $sb 0 'BLOCK_RECORD'; _G $sb 5 $hPS; _G $sb 330 $hBlkRecTbl
  _G $sb 100 'AcDbSymbolTableRecord'; _G $sb 100 'AcDbBlockTableRecord'; _G $sb 2 '*Paper_Space'; _G $sb 70 0
  foreach ($n in $script:DOC.blocos.Keys) {
    _G $sb 0 'BLOCK_RECORD'; _G $sb 5 $script:DOC.hBlkRec[$n]; _G $sb 330 $hBlkRecTbl
    _G $sb 100 'AcDbSymbolTableRecord'; _G $sb 100 'AcDbBlockTableRecord'; _G $sb 2 $n; _G $sb 70 0
  }
  _G $sb 0 'ENDTAB'
  _G $sb 0 'ENDSEC'

  # ---------------- BLOCKS ----------------
  _G $sb 0 'SECTION'; _G $sb 2 'BLOCKS'
  # model space
  $h=_NovoH
  _G $sb 0 'BLOCK'; _G $sb 5 $h; _G $sb 330 $hMS
  _G $sb 100 'AcDbEntity'; _G $sb 8 '0'; _G $sb 100 'AcDbBlockBegin'
  _G $sb 2 '*Model_Space'; _G $sb 70 0
  _G $sb 10 '0.0'; _G $sb 20 '0.0'; _G $sb 30 '0.0'; _G $sb 3 '*Model_Space'; _G $sb 1 ''
  $h=_NovoH
  _G $sb 0 'ENDBLK'; _G $sb 5 $h; _G $sb 330 $hMS
  _G $sb 100 'AcDbEntity'; _G $sb 8 '0'; _G $sb 100 'AcDbBlockEnd'
  # paper space
  $h=_NovoH
  _G $sb 0 'BLOCK'; _G $sb 5 $h; _G $sb 330 $hPS
  _G $sb 100 'AcDbEntity'; _G $sb 67 1; _G $sb 8 '0'; _G $sb 100 'AcDbBlockBegin'
  _G $sb 2 '*Paper_Space'; _G $sb 70 0
  _G $sb 10 '0.0'; _G $sb 20 '0.0'; _G $sb 30 '0.0'; _G $sb 3 '*Paper_Space'; _G $sb 1 ''
  $h=_NovoH
  _G $sb 0 'ENDBLK'; _G $sb 5 $h; _G $sb 330 $hPS
  _G $sb 100 'AcDbEntity'; _G $sb 67 1; _G $sb 8 '0'; _G $sb 100 'AcDbBlockEnd'
  # blocos do usuario
  foreach ($n in $script:DOC.blocos.Keys) {
    $b = $script:DOC.blocos[$n]; $hbr = $script:DOC.hBlkRec[$n]
    $h=_NovoH
    _G $sb 0 'BLOCK'; _G $sb 5 $h; _G $sb 330 $hbr
    _G $sb 100 'AcDbEntity'; _G $sb 8 '0'; _G $sb 100 'AcDbBlockBegin'
    _G $sb 2 $n; _G $sb 70 0
    _G $sb 10 (_Num $b.base[0]); _G $sb 20 (_Num $b.base[1]); _G $sb 30 '0.0'
    _G $sb 3 $n; _G $sb 1 ''
    foreach ($e in $b.ents) { _EscreveEnt $sb $e $hbr }
    $h=_NovoH
    _G $sb 0 'ENDBLK'; _G $sb 5 $h; _G $sb 330 $hbr
    _G $sb 100 'AcDbEntity'; _G $sb 8 '0'; _G $sb 100 'AcDbBlockEnd'
  }
  _G $sb 0 'ENDSEC'

  # ---------------- ENTITIES ----------------
  _G $sb 0 'SECTION'; _G $sb 2 'ENTITIES'
  foreach ($e in $script:DOC.ents) { _EscreveEnt $sb $e $hMS }
  _G $sb 0 'ENDSEC'

  # ---------------- OBJECTS ----------------
  _G $sb 0 'SECTION'; _G $sb 2 'OBJECTS'
  $hDicLayout=_NovoH; $hDicGroup=_NovoH; $hDicMline=_NovoH
  _G $sb 0 'DICTIONARY'; _G $sb 5 $hDictRaiz; _G $sb 330 '0'
  _G $sb 100 'AcDbDictionary'; _G $sb 281 1
  _G $sb 3 'ACAD_GROUP';      _G $sb 350 $hDicGroup
  _G $sb 3 'ACAD_LAYOUT';     _G $sb 350 $hDicLayout
  _G $sb 3 'ACAD_MLINESTYLE'; _G $sb 350 $hDicMline
  _G $sb 0 'DICTIONARY'; _G $sb 5 $hDicGroup; _G $sb 330 $hDictRaiz
  _G $sb 100 'AcDbDictionary'; _G $sb 281 1
  _G $sb 0 'DICTIONARY'; _G $sb 5 $hDicMline; _G $sb 330 $hDictRaiz
  _G $sb 100 'AcDbDictionary'; _G $sb 281 1
  $hLayModel=_NovoH
  _G $sb 0 'DICTIONARY'; _G $sb 5 $hDicLayout; _G $sb 330 $hDictRaiz
  _G $sb 100 'AcDbDictionary'; _G $sb 281 1
  _G $sb 3 'Model'; _G $sb 350 $hLayModel
  _G $sb 0 'LAYOUT'; _G $sb 5 $hLayModel; _G $sb 330 $hDicLayout
  _G $sb 100 'AcDbPlotSettings'; _G $sb 1 ''; _G $sb 2 'none_device'; _G $sb 4 ''
  _G $sb 6 ''; _G $sb 40 '0.0'; _G $sb 41 '0.0'; _G $sb 42 '0.0'; _G $sb 43 '0.0'
  _G $sb 44 '0.0'; _G $sb 45 '0.0'; _G $sb 46 '0.0'; _G $sb 47 '0.0'; _G $sb 48 '0.0'
  _G $sb 49 '0.0'; _G $sb 140 '0.0'; _G $sb 141 '0.0'; _G $sb 142 '1.0'; _G $sb 143 '1.0'
  _G $sb 70 688; _G $sb 72 0; _G $sb 73 0; _G $sb 74 5; _G $sb 7 ''
  _G $sb 75 16; _G $sb 147 '1.0'; _G $sb 148 '0.0'; _G $sb 149 '0.0'
  _G $sb 100 'AcDbLayout'; _G $sb 1 'Model'; _G $sb 70 1; _G $sb 71 0
  _G $sb 10 '0.0'; _G $sb 20 '0.0'; _G $sb 11 '12.0'; _G $sb 21 '9.0'
  _G $sb 12 '0.0'; _G $sb 22 '0.0'; _G $sb 32 '0.0'
  _G $sb 14 '0.0'; _G $sb 24 '0.0'; _G $sb 34 '0.0'
  _G $sb 15 '0.0'; _G $sb 25 '0.0'; _G $sb 35 '0.0'
  _G $sb 146 '0.0'
  _G $sb 13 '0.0'; _G $sb 23 '0.0'; _G $sb 33 '0.0'
  _G $sb 16 '1.0'; _G $sb 26 '0.0'; _G $sb 36 '0.0'
  _G $sb 17 '0.0'; _G $sb 27 '1.0'; _G $sb 37 '0.0'
  _G $sb 76 0; _G $sb 330 $hMS
  _G $sb 0 'ENDSEC'

  _G $sb 0 'EOF'
  [System.IO.File]::WriteAllText($caminho, $sb.ToString(), (New-Object System.Text.UTF8Encoding($false)))
  return $script:DOC.ents.Count
}
