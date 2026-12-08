# Renderiza um conjunto de arquivos Markdown num PDF A4 paginado, usando o canvas.
# Suporta: titulos h1-h4, paragrafos, negrito inline, listas, tabelas, blocos de
# codigo, citacoes e linhas horizontais.

$script:PG_W = 210.0; $script:PG_H = 297.0
$script:M_ESQ = 25.0; $script:M_DIR = 15.0; $script:M_SUP = 18.0; $script:M_INF = 18.0
$script:cursorY = 0.0
$script:pag = 1
$script:tituloCorrente = ''

function _LarguraUtil { $script:PG_W - $script:M_ESQ - $script:M_DIR }

function _Rodape {
  $y = $script:PG_H - $script:M_INF + 8
  C_Line $script:M_ESQ ($y-3) ($script:PG_W-$script:M_DIR) ($y-3) '#cccccc' 0.2
  C_Text $script:M_ESQ $y $script:tituloCorrente 2.4 'start' '#888888'
  C_Text ($script:PG_W-$script:M_DIR) $y "pag. $($script:pag)" 2.4 'end' '#888888'
}

function _QuebraPagina {
  _Rodape
  $script:pag = C_NovaPagina
  $script:cursorY = $script:M_SUP
}

function _Garante([double]$altura) {
  if (($script:cursorY + $altura) -gt ($script:PG_H - $script:M_INF)) { _QuebraPagina }
}

# quebra o texto em linhas que cabem na largura dada
function _Quebrar([string]$txt,[double]$larg,[double]$tam,[bool]$bold) {
  $palavras = $txt -split '\s+'
  $linhas = @(); $atual = ''
  foreach ($p in $palavras) {
    if ($p -eq '') { continue }
    $teste = if ($atual -eq '') { $p } else { "$atual $p" }
    if ((_TxtW $teste $tam $bold) -le $larg) { $atual = $teste }
    else { if ($atual -ne '') { $linhas += $atual }; $atual = $p }
  }
  if ($atual -ne '') { $linhas += $atual }
  if ($linhas.Count -eq 0) { $linhas = @('') }
  return ,$linhas
}

# remove marcacao inline que nao vamos renderizar
function _Limpar([string]$s) {
  $s = $s -replace '\*\*(.+?)\*\*','$1'
  $s = $s -replace '(?<!\*)\*(?!\*)(.+?)(?<!\*)\*(?!\*)','$1'
  $s = $s -replace '`(.+?)`','$1'
  $s = $s -replace '\[(.+?)\]\((.+?)\)','$1'
  # sobras de negrito: o par ** pode comecar numa linha e fechar na seguinte,
  # e ai o regex acima nao casa e os asteriscos iriam impressos
  $s = $s -replace '\*\*',''
  # caixas de marcacao no inicio de item de lista
  $s = $s -replace '^\s*\[[ xX]\]\s*',''
  return (_AsciiSeguro $s)
}

function _Paragrafo([string]$txt,[double]$tam,[string]$cor,[bool]$bold,[double]$recuo=0) {
  $larg = (_LarguraUtil) - $recuo
  $linhas = _Quebrar (_Limpar $txt) $larg $tam $bold
  $lh = $tam * 1.45
  foreach ($l in $linhas) {
    _Garante $lh
    C_Text ($script:M_ESQ + $recuo) ($script:cursorY + $tam) $l $tam 'start' $cor $bold
    $script:cursorY += $lh
  }
}

function _Titulo([int]$nivel,[string]$txt) {
  $cfg = switch ($nivel) {
    1 { @{tam=6.0; esp=7.0; cor='#000000'; regua=$true} }
    2 { @{tam=4.4; esp=5.0; cor='#0a3d7a'; regua=$true} }
    3 { @{tam=3.5; esp=3.5; cor='#0a3d7a'; regua=$false} }
    default { @{tam=3.0; esp=2.5; cor='#333333'; regua=$false} }
  }
  $limpo = _Limpar $txt
  # reduz a fonte ate o titulo caber, e ainda assim quebra em linhas se preciso
  $tam = $cfg.tam
  while ($tam -gt 3.0 -and (_TxtW $limpo $tam $true) -gt ((_LarguraUtil) * 2)) { $tam -= 0.4 }
  $linhasTit = _Quebrar $limpo (_LarguraUtil) $tam $true

  _Garante ($tam * 1.35 * $linhasTit.Count + $cfg.esp + 11)
  $script:cursorY += $cfg.esp
  if ($nivel -le 2) { $script:tituloCorrente = $limpo }
  if ($nivel -le 3 -and $null -ne $script:TOC) {
    [void]$script:TOC.Add(@{ n=$nivel; t=$limpo; p=$script:pag })
  }
  foreach ($lt in $linhasTit) {
    C_Text $script:M_ESQ ($script:cursorY + $tam) $lt $tam 'start' $cfg.cor $true
    $script:cursorY += $tam * 1.35
  }
  if ($cfg.regua) {
    C_Line $script:M_ESQ $script:cursorY ($script:PG_W-$script:M_DIR) $script:cursorY $cfg.cor 0.4
    $script:cursorY += 2.0
  }
  $script:cursorY += 1.0
}

function _DesenharLinhaTabela($wrap,[double]$alt,[double]$tam,[bool]$cabecalho,[double[]]$cols,[double]$larg) {
  $y = $script:cursorY
  if ($cabecalho) { C_Rect $script:M_ESQ $y $larg $alt '#dce6f2' '#666666' 0.25 }
  else { C_Rect $script:M_ESQ $y $larg $alt $null '#999999' 0.15 }
  $x = $script:M_ESQ
  for ($i=0; $i -lt $cols.Count; $i++) {
    $ls = $wrap[$i]
    for ($k=0; $k -lt $ls.Count; $k++) {
      C_Text ($x+1) ($y + 1.2 + ($k+1)*$tam*1.15) $ls[$k] $tam 'start' '#000000' $cabecalho
    }
    if ($i -lt $cols.Count-1) { C_Line ($x+$cols[$i]) $y ($x+$cols[$i]) ($y+$alt) '#999999' 0.15 }
    $x += $cols[$i]
  }
  $script:cursorY += $alt
}

function _Tabela($linhasTab) {
  # separa cabecalho e corpo, descartando a linha de alinhamento
  $celulas = @()
  foreach ($l in $linhasTab) {
    if ($l -match '^\s*\|[\s\-:|]+\|\s*$') { continue }
    $t = $l.Trim().Trim('|')
    $celulas += ,@($t -split '\s*\|\s*' | ForEach-Object { _Limpar $_.Trim() })
  }
  if ($celulas.Count -eq 0) { return }
  $nCol = ($celulas | ForEach-Object { $_.Count } | Measure-Object -Maximum).Maximum
  # Uma tabela longa nao deve comecar com apenas uma ou duas linhas no rodape.
  if ($celulas.Count -ge 20 -and (($script:PG_H - $script:M_INF) - $script:cursorY) -lt 45.0) {
    _QuebraPagina
  }
  $tam = 2.3
  if ($nCol -ge 14) { $tam = 2.0 } elseif ($nCol -ge 9) { $tam = 1.9 } elseif ($nCol -ge 7) { $tam = 2.0 }

  # largura de cada coluna proporcional ao conteudo, com minimo e maximo
  $pesos = New-Object double[] $nCol
  foreach ($lin in $celulas) {
    for ($i=0; $i -lt $nCol; $i++) {
      $txt = if ($i -lt $lin.Count) { $lin[$i] } else { '' }
      $w = _TxtW $txt $tam $false
      if ($w -gt $pesos[$i]) { $pesos[$i] = [math]::Min($w, 70.0) }
    }
  }
  $soma = ($pesos | Measure-Object -Sum).Sum
  $larg = _LarguraUtil
  $cols = New-Object double[] $nCol
  for ($i=0; $i -lt $nCol; $i++) { $cols[$i] = [math]::Max(($pesos[$i]/$soma)*($larg-2), 8.0) }
  $escala = ($larg-1) / (($cols | Measure-Object -Sum).Sum)
  for ($i=0; $i -lt $nCol; $i++) { $cols[$i] = $cols[$i]*$escala }
  if ($nCol -ge 14 -and $cols[1] -lt 10.0) {
    $ajuste = 10.0 - $cols[1]
    $cols[1] = 10.0
    $cols[2] -= $ajuste
  }

  $script:cursorY += 1.5
  $primeira = $true
  $cabWrap = $null; $cabAlt = 0.0
  foreach ($lin in $celulas) {
    # quebra cada celula e descobre a altura da linha
    $wrap = @(); $maxL = 1
    for ($i=0; $i -lt $nCol; $i++) {
      $txt = if ($i -lt $lin.Count) { $lin[$i] } else { '' }
      $ls = _Quebrar $txt ($cols[$i]-2) $tam $primeira
      $wrap += ,$ls
      if ($ls.Count -gt $maxL) { $maxL = $ls.Count }
    }
    $alt = $maxL * ($tam*1.35) + 1.4
    if ($primeira) { $cabWrap = $wrap; $cabAlt = $alt }
    if (($script:cursorY + $alt) -gt ($script:PG_H - $script:M_INF)) {
      _QuebraPagina
      if (-not $primeira) { _DesenharLinhaTabela $cabWrap $cabAlt $tam $true $cols $larg }
    }
    _DesenharLinhaTabela $wrap $alt $tam $primeira $cols $larg
    $primeira = $false
  }
  $script:cursorY += 2.5
}

function _Codigo($linhasCod) {
  $tam = 2.2; $lh = $tam*1.35
  $alt = $linhasCod.Count * $lh + 3
  _Garante ([math]::Min($alt, 60))
  $y0 = $script:cursorY
  $nIni = $script:pag
  foreach ($lOrig in $linhasCod) {
    $l = _AsciiSeguro $lOrig
    _Garante $lh
    if ($script:pag -ne $nIni) { $y0 = $script:cursorY; $nIni = $script:pag }
    C_Text ($script:M_ESQ+2) ($script:cursorY + $tam) $l $tam 'start' '#1a4a1a' $false
    $script:cursorY += $lh
  }
  C_Rect ($script:M_ESQ) ($y0-1) (_LarguraUtil) ($script:cursorY-$y0+2) $null '#bbbbbb' 0.2
  $script:cursorY += 2.5
}

# ---------------------------------------------------------------------------
# EQUACAO EM DESTAQUE
# Delimitada por $$ no markdown. Sai centralizada, em corpo maior, com o
# numero da equacao alinhado a direita — a forma usual em memorial de calculo.
# ---------------------------------------------------------------------------
$script:nEq = 0
function _Equacao($linhasEq) {
  $script:cursorY += 3.0
  $script:nEq++
  $num  = "($($script:nEq))"
  $larg = (_LarguraUtil) - 14            # reserva a faixa do numero da equacao
  $xc   = $script:M_ESQ + (_LarguraUtil)/2
  $xd   = $script:PG_W - $script:M_DIR
  $primeira = $true
  foreach ($le in $linhasEq) {
    $txt = $le.Trim()
    if ($txt -eq '') { continue }
    # reduz o corpo ate a expressao caber na largura util
    $tam = 3.3
    $m = M_Montar $txt $tam
    while ($m.w -gt $larg -and $tam -gt 1.9) { $tam -= 0.15; $m = M_Montar $txt $tam }
    $alt = [double]$m.asc + [double]$m.desc
    _Garante ($alt + 3.0)
    $yb = $script:cursorY + [double]$m.asc + 1.2
    M_Desenhar $m ($xc - ([double]$m.w)/2.0) $yb
    if ($primeira) {
      C_Text $xd $yb $num 2.6 'end' '#666666' $false
      $primeira = $false
    }
    $script:cursorY += $alt + 3.0
  }
  $script:cursorY += 3.0
}

# Sumario: emitido entre a capa e o corpo, com as paginas vindas de uma
# primeira passagem de renderizacao (ver gerar_memorial.ps1).
function _Sumario($entradas) {
  $script:cursorY = $script:M_SUP
  C_Text $script:M_ESQ ($script:cursorY + 6.0) 'SUMÁRIO' 6.0 'start' '#000000' $true
  $script:cursorY += 8.0
  C_Line $script:M_ESQ $script:cursorY ($script:PG_W-$script:M_DIR) $script:cursorY '#000000' 0.4
  $script:cursorY += 5.0
  $xd = $script:PG_W - $script:M_DIR
  foreach ($e in $entradas) {
    $tam = switch ([int]$e.n) { 1 {3.2} 2 {2.8} default {2.5} }
    $rec = switch ([int]$e.n) { 1 {0.0} 2 {5.0} default {11.0} }
    $bold = ([int]$e.n -eq 1)
    $lh = $tam * 1.45
    if (($script:cursorY + $lh) -gt ($script:PG_H - $script:M_INF)) { _QuebraPagina }
    $y = $script:cursorY + $tam
    $txt = $e.t
    C_Text ($script:M_ESQ + $rec) $y $txt $tam 'start' '#000000' $bold
    C_Text $xd $y ([string]$e.p) $tam 'end' '#000000' $false
    # linha de chamada pontilhada entre o titulo e o numero
    $x1 = $script:M_ESQ + $rec + (_TxtW $txt $tam $bold) + 2.0
    $x2 = $xd - 6.0
    if ($x2 -gt $x1) { C_Line $x1 ($y-0.8) $x2 ($y-0.8) '#bbbbbb' 0.12 }
    $script:cursorY += $lh
  }
  $script:pag = C_NovaPagina
  $script:cursorY = $script:M_SUP
}

function RenderizarMarkdown([string[]]$arquivos,[string]$saidaPdf,[string]$tituloCapa,[string]$subtitulo,
                            [string]$aluno='',[string]$matricula='',[string]$data='',$tocEntradas=$null,
                            [bool]$compactar=$false) {
  $script:nEq = 0
  C_Novo
  $script:pag = 1
  C_Pagina 1

  # ---------------- capa ----------------
  C_Rect 0 0 $script:PG_W 62 '#0a3d7a' $null 0
  C_Text ($script:PG_W/2) 26 'INSTITUTO FEDERAL DE SANTA CATARINA' 4.6 'middle' '#ffffff' $true
  C_Text ($script:PG_W/2) 34 'Campus Florianopolis  -  DAELN' 3.4 'middle' '#cddcf0'
  C_Text ($script:PG_W/2) 48 'INSTALACOES ELETRICAS' 5.4 'middle' '#ffffff' $true
  $linhasCapa = $tituloCapa.Split("`n")
  for ($j=0; $j -lt $linhasCapa.Count; $j++) {
    C_Text ($script:PG_W/2) (94 + $j*10) $linhasCapa[$j] 8.0 'middle' '#0a3d7a' $true
  }
  C_Line 45 111 165 111 '#0a3d7a' 0.6
  foreach ($i in 0..($subtitulo.Split("`n").Count-1)) {
    C_Text ($script:PG_W/2) (124 + $i*7) $subtitulo.Split("`n")[$i] 3.6 'middle' '#333333'
  }
  C_Text ($script:PG_W/2) 200 'MEMORIAL DESCRITIVO E DE CALCULO' 4.4 'middle' '#000000' $true
  C_Text ($script:PG_W/2) 210 'Metodologia: MUSSOI (2024) - NBR-5410:2004 - Celesc N-321.0001' 3.0 'middle' '#666666'
  C_Rect 45 228 120 36 $null '#999999' 0.3
  C_Text 48 236 'Aluno:' 3.0 'start' '#666666' $true
  if ($aluno) { C_Text 48 243.5 $aluno 3.4 'start' '#000000' $true }
  C_Line 48 246 162 246 '#000000' 0.25
  C_Text 48 253 'Matricula:' 3.0 'start' '#666666' $true
  if ($matricula) { C_Text 72 253 $matricula 3.0 'start' '#000000' $true }
  C_Text 48 260 'Data:' 3.0 'start' '#666666' $true
  if ($data) { C_Text 72 260 $data 3.0 'start' '#000000' $true }
  C_Text ($script:PG_W/2) 285 'Prof. Fernando Luiz Rosa Mussoi' 3.2 'middle' '#333333'

  $script:pag = C_NovaPagina
  $script:cursorY = $script:M_SUP
  $script:TOC = New-Object System.Collections.ArrayList
  $script:tituloCorrente = '' 
  if ($tocEntradas) {
    $guarda = $script:TOC; $script:TOC = $null      # o sumario nao se indexa
    _Sumario $tocEntradas
    $script:TOC = $guarda
  }

  for ($idxArq = 0; $idxArq -lt $arquivos.Count; $idxArq++) {
    $arq = $arquivos[$idxArq]
    if (-not (Test-Path $arq)) { continue }
    $linhas = [System.IO.File]::ReadAllLines($arq, [System.Text.Encoding]::UTF8)
    $i = 0
    while ($i -lt $linhas.Count) {
      $l = $linhas[$i]

      if ($l -match '^\s*```') {                       # bloco de codigo
        $cod = @(); $i++
        while ($i -lt $linhas.Count -and $linhas[$i] -notmatch '^\s*```') { $cod += $linhas[$i]; $i++ }
        $i++
        _Codigo $cod
        continue
      }
      if ($l -match '^\s*\$\$\s*$') {                  # equacao em destaque
        $i++; $eq=@()
        while ($i -lt $linhas.Count -and $linhas[$i] -notmatch '^\s*\$\$\s*$') { $eq += $linhas[$i]; $i++ }
        $i++; _Equacao $eq; continue
      }
      if ($l -match '^\s*\|.*\|\s*$') {                # tabela
        $tab = @();
        while ($i -lt $linhas.Count -and $linhas[$i] -match '^\s*\|.*\|\s*$') { $tab += $linhas[$i]; $i++ }
        _Tabela $tab
        continue
      }
      if ($l -match '^####\s+(.*)') { _Titulo 4 $matches[1]; $i++; continue }
      if ($l -match '^###\s+(.*)')  { _Titulo 3 $matches[1]; $i++; continue }
      if ($l -match '^##\s+(.*)')   { _Titulo 2 $matches[1]; $i++; continue }
      if ($l -match '^#\s+(.*)')    { _Titulo 1 $matches[1]; $i++; continue }
      if ($l -match '^\s*(---+|===+|\*\*\*+)\s*$') {
        _Garante 4
        C_Line $script:M_ESQ $script:cursorY ($script:PG_W-$script:M_DIR) $script:cursorY '#cccccc' 0.3
        $script:cursorY += 3.5; $i++; continue
      }
      if ($l -match '^\s*>\s?(.*)') {                  # citacao
        $y0 = $script:cursorY
        _Paragrafo $matches[1] 2.6 '#444444' $false 6
        C_Line ($script:M_ESQ+2) $y0 ($script:M_ESQ+2) $script:cursorY '#0a3d7a' 0.8
        $i++; continue
      }
      if ($l -match '^\s*[-*+]\s+(.*)') {              # lista com marcador
        _Garante 4
        C_Text ($script:M_ESQ+2.5) ($script:cursorY+2.7) '-' 2.7 'start' '#0a3d7a' $true
        _Paragrafo $matches[1] 2.7 '#000000' $false 6
        $i++; continue
      }
      if ($l -match '^\s*(\d+)\.\s+(.*)') {            # lista numerada
        _Garante 4
        C_Text ($script:M_ESQ+2) ($script:cursorY+2.7) "$($matches[1])." 2.7 'start' '#0a3d7a' $true
        _Paragrafo $matches[2] 2.7 '#000000' $false 7
        $i++; continue
      }
      if ($l.Trim() -eq '') { $script:cursorY += 1.8; $i++; continue }
      _Paragrafo $l 2.7 '#000000' $false 0
      $i++
    }
    # No memorial compacto, deixa a paginacao natural aproveitar o espaco.
    if (-not $compactar -and $idxArq -lt ($arquivos.Count - 1) -and $script:cursorY -gt 145.0) {
      _QuebraPagina
    }
  }
  _Rodape
  C_SalvarPDF $saidaPdf $script:PG_W $script:PG_H
  return (C_TotalPaginas)
}
