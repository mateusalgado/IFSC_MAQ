param([Parameter(Mandatory=$true)][string]$Pdf)
$ErrorActionPreference='Stop'
$bytes = [System.IO.File]::ReadAllBytes($Pdf)
$enc = [System.Text.Encoding]::GetEncoding(28591)   # Latin-1: 1 byte = 1 char
$s = $enc.GetString($bytes)

$rx = [regex]'(?<num>\d+)\s+(?<gen>\d+)\s+obj'
$res = @()
foreach ($m in $rx.Matches($s)) {
  $start = $m.Index + $m.Length
  $stIdx = $s.IndexOf('stream', $start)
  $eoIdx = $s.IndexOf('endobj', $start)
  if ($stIdx -lt 0) { continue }
  if ($eoIdx -ge 0 -and $eoIdx -lt $stIdx) { continue }
  if (($stIdx - $start) -gt 4000) { continue }
  $dict = $s.Substring($start, $stIdx - $start)
  if ($dict -notmatch '/Subtype\s*/Image') { continue }

  function G($pat) { if ($dict -match $pat) { $matches[1] } else { '' } }
  $w   = G '/Width\s+(\d+)'
  $h   = G '/Height\s+(\d+)'
  $bpc = G '/BitsPerComponent\s+(\d+)'
  $len = G '/Length\s+(\d+)'
  $flt = G '/Filter\s*/([A-Za-z0-9]+)'
  $cs  = G '/ColorSpace\s*/?([A-Za-z0-9]+)'
  $pred= G '/Predictor\s+(\d+)'
  $mask = if ($dict -match '/ImageMask\s*true') { 'MASK' } else { '' }
  $res += [pscustomobject]@{
    Obj=[int]$m.Groups['num'].Value; W=$w; H=$h; BPC=$bpc; CS=$cs; Filter=$flt; Pred=$pred; Len=$len; Mask=$mask
    DictOff=$start; StreamOff=$stIdx
  }
}
$res | Sort-Object Obj | Format-Table Obj,W,H,BPC,CS,Filter,Pred,Len,Mask -AutoSize
"TOTAL DE IMAGENS: $($res.Count)"
