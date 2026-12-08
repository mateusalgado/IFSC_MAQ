# ============================================================================
# RENDERIZADOR DE EXPRESSOES MATEMATICAS (subconjunto de LaTeX)
#
# Desenha fracao empilhada com barra, indices, expoentes, radical e os simbolos
# usuais, direto no canvas vetorial — sem depender de LaTeX ou de imagem.
#
# Suporta: \frac{}{} \dfrac{}{} \sqrt{} \text{} \mathrm{} _{} ^{} \cdot \times
#          \pm \approx \leq \geq \neq \to \Rightarrow \ldots \, \; \quad \qquad
#          e as letras gregas usadas em instalacoes eletricas.
#
# API:  $m = M_Montar "D=\frac{V_o}{V_{in}}=0,3333" 3.2
#       M_Desenhar $m $x $yBase
#       $m.w / $m.asc / $m.desc  -> largura, altura acima e abaixo da linha base
# ============================================================================

# ATENCAO: hashtable literal do PowerShell tem chave INSENSIVEL a maiusculas e
# recusaria \Delta junto de \delta. LaTeX e sensivel ao caso, por isso aqui o
# dicionario e ordinal.
$script:MSimb = New-Object 'System.Collections.Generic.Dictionary[string,string]' ([System.StringComparer]::Ordinal)
$script:MEspaco = New-Object 'System.Collections.Generic.Dictionary[string,double]' ([System.StringComparer]::Ordinal)
function _MS([string]$k,[string]$v) { $script:MSimb[$k] = $v }
function _ME([string]$k,[double]$v) { $script:MEspaco[$k] = $v }

# operadores e relacoes
_MS 'cdot' '·'; _MS 'times' '×'; _MS 'pm' '±'; _MS 'div' '÷'
_MS 'approx' '~'; _MS 'simeq' '~'; _MS 'propto' '~'
_MS 'leq' '<='; _MS 'le' '<='; _MS 'geq' '>='; _MS 'ge' '>='
_MS 'neq' '<>'; _MS 'ne' '<>'; _MS 'equiv' '='
_MS 'to' '->'; _MS 'rightarrow' '->'; _MS 'leftarrow' '<-'
_MS 'Rightarrow' '=>'; _MS 'Leftarrow' '<='
_MS 'ldots' '...'; _MS 'dots' '...'; _MS 'infty' 'inf'; _MS 'circ' '°'
# letras gregas (minusculas e maiusculas, distintas)
_MS 'alpha' 'alfa'; _MS 'beta' 'beta'; _MS 'gamma' 'gama'; _MS 'Gamma' 'Gama'
_MS 'delta' 'delta'; _MS 'Delta' 'D'
_MS 'eta' 'eta'; _MS 'theta' 'theta'; _MS 'Theta' 'Theta'
_MS 'lambda' 'lambda'; _MS 'mu' 'µ'; _MS 'pi' 'pi'; _MS 'rho' 'rho'
_MS 'sigma' 'sigma'; _MS 'Sigma' 'Soma'; _MS 'sum' 'Soma'
_MS 'phi' 'fi'; _MS 'varphi' 'fi'; _MS 'Phi' 'FI'
_MS 'omega' 'w'; _MS 'Omega' 'ohm'
_MS 'varepsilon' 'e'; _MS 'epsilon' 'e'; _MS 'tau' 'tau'
# macros ignoradas
_MS 'left' ''; _MS 'right' ''; _MS 'displaystyle' ''; _MS 'limits' ''
# espacos, em fracao de corpo
_ME ',' 0.17; _ME ';' 0.28; _ME ':' 0.22; _ME '!' -0.17
_ME 'quad' 1.0; _ME 'qquad' 2.0; _ME ' ' 0.28
# ---------------------------------------------------------------- tokenizacao
function _M_Ate([string]$s,[int]$i) {
  # devolve o conteudo de um grupo { } que comeca em $i (apontando para '{')
  $n = 0
  for ($k=$i; $k -lt $s.Length; $k++) {
    if ($s[$k] -eq '{') { $n++ }
    elseif ($s[$k] -eq '}') { $n--; if ($n -eq 0) { return @{ txt=$s.Substring($i+1, $k-$i-1); fim=$k } } }
  }
  return @{ txt=$s.Substring($i+1); fim=($s.Length-1) }
}

# le o proximo argumento: grupo { } ou um unico caractere/macro
function _M_Arg([string]$s,[int]$i) {
  while ($i -lt $s.Length -and $s[$i] -eq ' ') { $i++ }
  if ($i -ge $s.Length) { return @{ txt=''; fim=($i-1) } }
  if ($s[$i] -eq '{') { return (_M_Ate $s $i) }
  if ($s[$i] -eq '\') {
    $k = $i+1
    while ($k -lt $s.Length -and $s[$k] -match '[A-Za-z]') { $k++ }
    return @{ txt=$s.Substring($i, $k-$i); fim=($k-1) }
  }
  return @{ txt=[string]$s[$i]; fim=$i }
}

function M_Analisar([string]$s,[double]$tam) {
  $itens = New-Object System.Collections.ArrayList
  $buf = ''
  $i = 0

  while ($i -lt $s.Length) {
    $c = $s[$i]
    if ($c -eq '\') {
      $k = $i+1
      while ($k -lt $s.Length -and $s[$k] -match '[A-Za-z]') { $k++ }
      $macro = $s.Substring($i+1, $k-$i-1)
      if ($macro -eq '') { $macro = [string]$s[$i+1]; $k = $i+2 }   # \, \; \! \:
      if ($buf -ne '') { [void]$itens.Add(@{ t='txt'; s=$buf }); $buf='' }

      if ($macro -eq 'frac' -or $macro -eq 'dfrac' -or $macro -eq 'tfrac') {
        $a = _M_Arg $s $k; $b = _M_Arg $s ($a.fim+1)
        [void]$itens.Add(@{ t='frac'; num=(M_Analisar $a.txt ($tam*0.95)); den=(M_Analisar $b.txt ($tam*0.95)) })
        $i = $b.fim+1; continue
      }
      if ($macro -eq 'sqrt') {
        $a = _M_Arg $s $k
        [void]$itens.Add(@{ t='sqrt'; arg=(M_Analisar $a.txt ($tam*0.95)) })
        $i = $a.fim+1; continue
      }
      if ($macro -eq 'text' -or $macro -eq 'mathrm' -or $macro -eq 'mathbf' -or $macro -eq 'operatorname') {
        $a = _M_Arg $s $k
        [void]$itens.Add(@{ t='txt'; s=(_AsciiSeguro $a.txt) })
        $i = $a.fim+1; continue
      }
      if ($script:MEspaco.ContainsKey($macro)) {
        [void]$itens.Add(@{ t='esp'; v=[double]$script:MEspaco[$macro] })
        $i = $k; continue
      }
      if ($script:MSimb.ContainsKey($macro)) {
        $buf += $script:MSimb[$macro]
        $i = $k; continue
      }
      $buf += $macro      # macro desconhecida: entra como texto
      $i = $k; continue
    }
    if ($c -eq '_' -or $c -eq '^') {
      if ($buf -ne '') { [void]$itens.Add(@{ t='txt'; s=$buf }); $buf='' }
      $a = _M_Arg $s ($i+1)
      $conteudo = $a.txt
      if ($conteudo.StartsWith('\')) {
        $mm = $conteudo.Substring(1)
        if ($script:MSimb.ContainsKey($mm)) { $conteudo = $script:MSimb[$mm] }
      }
      $tipo = if ($c -eq '_') { 'sub' } else { 'sup' }
      [void]$itens.Add(@{ t=$tipo; sub=(M_Analisar $conteudo ($tam*0.70)) })
      $i = $a.fim+1; continue
    }
    if ($c -eq '{' -or $c -eq '}') { $i++; continue }
    if ($c -eq '$') { $i++; continue }
    $buf += $c
    $i++
  }
  if ($buf -ne '') { [void]$itens.Add(@{ t='txt'; s=$buf }) }
  return @{ itens=$itens; tam=$tam }
}

# ------------------------------------------------------------------- medicao
function M_Medir($no) {
  $tam = [double]$no.tam
  $w = 0.0; $asc = $tam*0.72; $desc = $tam*0.22
  foreach ($it in $no.itens) {
    switch ($it.t) {
      'txt' {
        $it.w = _TxtW (_AsciiSeguro $it.s) $tam $false
        $w += $it.w
      }
      'esp' { $it.w = [double]$it.v * $tam; $w += $it.w }
      'frac' {
        $mn = M_Medir $it.num; $md = M_Medir $it.den
        $it.wn = $mn.w; $it.wd = $md.w
        $it.w  = ([math]::Max($mn.w, $md.w)) + $tam*0.5
        $eixo  = $tam*0.32
        $folga = $tam*0.16
        $it.asc  = $eixo + $folga + $mn.asc + $mn.desc
        $it.desc = $folga - $eixo + $md.asc + $md.desc
        if ($it.asc  -gt $asc)  { $asc  = $it.asc }
        if ($it.desc -gt $desc) { $desc = $it.desc }
        $w += $it.w
      }
      'sqrt' {
        $ma = M_Medir $it.arg
        $it.wa = $ma.w
        $it.w  = $ma.w + $tam*0.85
        $it.asc = $ma.asc + $tam*0.22
        if ($it.asc -gt $asc) { $asc = $it.asc }
        if ($ma.desc -gt $desc) { $desc = $ma.desc }
        $w += $it.w
      }
      'sub' {
        $ms = M_Medir $it.sub
        $it.w = $ms.w; $w += $it.w
        $d = $tam*0.22 + $ms.desc
        if ($d -gt $desc) { $desc = $d }
      }
      'sup' {
        $ms = M_Medir $it.sub
        $it.w = $ms.w; $w += $it.w
        $a = $tam*0.44 + $ms.asc
        if ($a -gt $asc) { $asc = $a }
      }
    }
  }
  $no.w = $w; $no.asc = $asc; $no.desc = $desc
  return $no
}

function M_Montar([string]$expr,[double]$tam) {
  $no = M_Analisar $expr $tam
  return (M_Medir $no)
}

# ------------------------------------------------------------------- desenho
function M_Desenhar($no,[double]$x,[double]$yBase,[string]$cor='#000000') {
  $tam = [double]$no.tam
  foreach ($it in $no.itens) {
    switch ($it.t) {
      'txt' {
        C_Text $x $yBase (_AsciiSeguro $it.s) $tam 'start' $cor $false
        $x += [double]$it.w
      }
      'esp' { $x += [double]$it.w }
      'frac' {
        $cx = $x + ([double]$it.w)/2.0
        $eixo = $yBase - $tam*0.32
        $folga = $tam*0.16
        $yn = $eixo - $folga - [double]$it.num.desc
        $yd = $eixo + $folga + [double]$it.den.asc
        M_Desenhar $it.num ($cx - ([double]$it.wn)/2.0) $yn $cor
        M_Desenhar $it.den ($cx - ([double]$it.wd)/2.0) $yd $cor
        C_Line ($x + $tam*0.12) $eixo ($x + [double]$it.w - $tam*0.12) $eixo $cor ($tam*0.075)
        $x += [double]$it.w
      }
      'sqrt' {
        $ma = $it.arg
        $topo = $yBase - [double]$ma.asc - $tam*0.18
        $pe   = $yBase + [double]$ma.desc*0.6
        C_Line ($x + $tam*0.10) ($yBase - $tam*0.22) ($x + $tam*0.30) $pe $cor ($tam*0.07)
        C_Line ($x + $tam*0.30) $pe ($x + $tam*0.52) $topo $cor ($tam*0.07)
        C_Line ($x + $tam*0.52) $topo ($x + [double]$it.w - $tam*0.10) $topo $cor ($tam*0.06)
        M_Desenhar $ma ($x + $tam*0.62) $yBase $cor
        $x += [double]$it.w
      }
      'sub' {
        M_Desenhar $it.sub $x ($yBase + $tam*0.22) $cor
        $x += [double]$it.w
      }
      'sup' {
        M_Desenhar $it.sub $x ($yBase - $tam*0.44) $cor
        $x += [double]$it.w
      }
    }
  }
}
