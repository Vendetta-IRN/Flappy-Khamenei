@echo off
cd /d "%~dp0"
title Flappy Bird Server
powershell -NoProfile -ExecutionPolicy Bypass -Command "$f=[IO.File]::ReadAllText('%~f0'); $i=$f.IndexOf('#PS'+'START'); iex $f.Substring($i)"
exit /b
#PSSTART
$root = (Get-Location).Path
$mime = @{
  '.html'='text/html; charset=utf-8'; '.js'='application/javascript'; '.css'='text/css';
  '.png'='image/png'; '.jpg'='image/jpeg'; '.jpeg'='image/jpeg'; '.webp'='image/webp';
  '.gif'='image/gif'; '.svg'='image/svg+xml'; '.mp3'='audio/mpeg'; '.ogg'='audio/ogg';
  '.wav'='audio/wav'; '.json'='application/json'
}

$h = $null; $port = 0
foreach ($p in 8000..8020) {
  $t = New-Object Net.HttpListener
  $t.Prefixes.Add("http://localhost:$p/")
  try { $t.Start(); $h = $t; $port = $p; break } catch { }
}
if (-not $h) {
  Write-Host "No free port found between 8000 and 8020." -ForegroundColor Red
  pause
  exit
}

Write-Host ""
Write-Host "Flappy Bird is running: http://localhost:$port/index.html" -ForegroundColor Green
Write-Host "Folder: $root"
Write-Host "Close this window to stop the server."
Start-Process "http://localhost:$port/index.html"

while ($h.IsListening) {
  $c = $h.GetContext()
  try {
    $rel = [Uri]::UnescapeDataString($c.Request.Url.AbsolutePath.TrimStart('/'))
    if ($rel -eq '') { $rel = 'index.html' }
    $path = [IO.Path]::GetFullPath((Join-Path $root $rel))
    if ($path.StartsWith($root) -and (Test-Path $path -PathType Leaf)) {
      $b = [IO.File]::ReadAllBytes($path)
      $ct = $mime[[IO.Path]::GetExtension($path).ToLower()]
      if (-not $ct) { $ct = 'application/octet-stream' }
      $c.Response.ContentType = $ct
      $c.Response.Headers.Add('Cache-Control', 'no-cache')
      $c.Response.ContentLength64 = $b.Length
      $c.Response.OutputStream.Write($b, 0, $b.Length)
    } else {
      $c.Response.StatusCode = 404
    }
  } catch { }
  finally { $c.Response.Close() }
}