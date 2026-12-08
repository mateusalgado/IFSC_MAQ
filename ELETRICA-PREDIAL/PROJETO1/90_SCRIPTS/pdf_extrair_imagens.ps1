# Extrai imagens embutidas de um PDF sem depender de poppler/ghostscript.
# Suporta: DCTDecode (JPEG), FlateDecode com DeviceRGB/DeviceGray 8bpc e DeviceGray 1bpc.
# Uso: pdf_extrair_imagens.ps1 -Pdf "arq.pdf" -Saida "pasta" [-MinLargura 500]
param(
  [Parameter(Mandatory=$true)][string]$Pdf,
  [Parameter(Mandatory=$true)][string]$Saida,
  [int]$MinLargura = 0,
  [int]$MinAltura  = 0
)
$ErrorActionPreference='Stop'
Add-Type -AssemblyName System.Drawing
if (-not (Test-Path $Saida)) { New-Item -ItemType Directory -Force $Saida | Out-Null }

$bytes = [System.IO.File]::ReadAllBytes($Pdf)
$enc = [System.Text.Encoding]::GetEncoding(28591)
$s = $enc.GetString($bytes)

function Inflate([byte[]]$data) {
  # pula cabecalho zlib de 2 bytes
  $ms = New-Object System.IO.MemoryStream(,$data)
  $null = $ms.Seek(2, 'Begin')
  $ds = New-Object System.IO.Compression.DeflateStream($ms, [System.IO.Compression.CompressionMode]::Decompress)
  $out = New-Object System.IO.MemoryStream
  $buf = New-Object byte[] 65536
  while (($n = $ds.Read($buf,0,$buf.Length)) -gt 0) { $out.Write($buf,0,$n) }
  $ds.Dispose(); $ms.Dispose()
  $out.ToArray()
}

$rx = [regex]'(?<num>\d+)\s+(?<gen>\d+)\s+obj'
$relatorio = @()
foreach ($m in $rx.Matches($s)) {
  $start = $m.Index + $m.Length
  $stIdx = $s.IndexOf('stream', $start)
  if ($stIdx -lt 0) { continue }
  $eoIdx = $s.IndexOf('endobj', $start)
  if ($eoIdx -ge 0 -and $eoIdx -lt $stIdx) { continue }
  if (($stIdx - $start) -gt 4000) { continue }
  $dict = $s.Substring($start, $stIdx - $start)
  if ($dict -notmatch '/Subtype\s*/Image') { continue }

  $obj = [int]$m.Groups['num'].Value
  $W = 0; $H = 0; $BPC = 8
  if ($dict -match '/Width\s+(\d+)')            { $W = [int]$matches[1] }
  if ($dict -match '/Height\s+(\d+)')           { $H = [int]$matches[1] }
  if ($dict -match '/BitsPerComponent\s+(\d+)') { $BPC = [int]$matches[1] }
  $isJpeg = $dict -match '/DCTDecode'
  $isGray = $dict -match '/DeviceGray'
  $isRGB  = $dict -match '/DeviceRGB'
  if ($dict -match '/ImageMask\s*true') { continue }   # mascaras nao interessam
  if ($W -lt $MinLargura -or $H -lt $MinAltura) { continue }

  # inicio dos dados do stream
  $p = $stIdx + 6
  if ($s[$p] -eq "`r") { $p++ }
  if ($s[$p] -eq "`n") { $p++ }

  # comprimento
  $len = -1
  if ($dict -match '/Length\s+(\d+)(?!\s+\d+\s+R)') { $len = [int]$matches[1] }
  $endIdx = $s.IndexOf('endstream', $p)
  if ($len -lt 0 -or ($p + $len) -gt $s.Length) { $len = $endIdx - $p }
  if ($endIdx -ge 0 -and ($p + $len) -gt $endIdx) { $len = $endIdx - $p }
  if ($len -le 0) { continue }

  $data = New-Object byte[] $len
  [Array]::Copy($bytes, $p, $data, 0, $len)

  try {
    if ($isJpeg) {
      $f = Join-Path $Saida ("obj{0:D4}_{1}x{2}.jpg" -f $obj,$W,$H)
      [System.IO.File]::WriteAllBytes($f, $data)
      $relatorio += "obj $obj  ${W}x${H}  JPEG  -> $(Split-Path -Leaf $f)"
    } else {
      $raw = Inflate $data
      $bmp = New-Object System.Drawing.Bitmap($W, $H, [System.Drawing.Imaging.PixelFormat]::Format24bppRgb)
      $rect = New-Object System.Drawing.Rectangle(0,0,$W,$H)
      $bd = $bmp.LockBits($rect,[System.Drawing.Imaging.ImageLockMode]::WriteOnly,[System.Drawing.Imaging.PixelFormat]::Format24bppRgb)
      $stride = $bd.Stride
      $dst = New-Object byte[] ($stride * $H)
      if ($isRGB -and $BPC -eq 8) {
        $srcStride = $W * 3
        for ($y=0; $y -lt $H; $y++) {
          $so = $y*$srcStride; $do = $y*$stride
          if (($so + $srcStride) -gt $raw.Length) { break }
          for ($x=0; $x -lt $W; $x++) {
            $dst[$do+$x*3+2] = $raw[$so+$x*3]     # R
            $dst[$do+$x*3+1] = $raw[$so+$x*3+1]   # G
            $dst[$do+$x*3]   = $raw[$so+$x*3+2]   # B
          }
        }
      } elseif ($isGray -and $BPC -eq 8) {
        $srcStride = $W
        for ($y=0; $y -lt $H; $y++) {
          $so = $y*$srcStride; $do = $y*$stride
          if (($so + $srcStride) -gt $raw.Length) { break }
          for ($x=0; $x -lt $W; $x++) {
            $v = $raw[$so+$x]
            $dst[$do+$x*3] = $v; $dst[$do+$x*3+1] = $v; $dst[$do+$x*3+2] = $v
          }
        }
      } elseif ($BPC -eq 1) {
        $srcStride = [math]::Ceiling($W / 8.0)
        for ($y=0; $y -lt $H; $y++) {
          $so = $y*$srcStride; $do = $y*$stride
          if (($so + $srcStride) -gt $raw.Length) { break }
          for ($x=0; $x -lt $W; $x++) {
            $b = $raw[$so + [math]::Floor($x/8)]
            $bit = ($b -shr (7 - ($x % 8))) -band 1
            $v = if ($bit -eq 1) { 255 } else { 0 }
            $dst[$do+$x*3] = $v; $dst[$do+$x*3+1] = $v; $dst[$do+$x*3+2] = $v
          }
        }
      } else {
        $bmp.UnlockBits($bd); $bmp.Dispose(); continue
      }
      [System.Runtime.InteropServices.Marshal]::Copy($dst, 0, $bd.Scan0, $dst.Length)
      $bmp.UnlockBits($bd)
      $f = Join-Path $Saida ("obj{0:D4}_{1}x{2}.png" -f $obj,$W,$H)
      $bmp.Save($f, [System.Drawing.Imaging.ImageFormat]::Png)
      $bmp.Dispose()
      $relatorio += "obj $obj  ${W}x${H}  Flate/$(if($isRGB){'RGB'}else{'Gray'})/${BPC}bpc -> $(Split-Path -Leaf $f)"
    }
  } catch {
    $relatorio += "obj $obj  ${W}x${H}  FALHOU: $($_.Exception.Message)"
  }
}
$relatorio | ForEach-Object { $_ }
"---- $($relatorio.Count) imagens processadas -> $Saida"
