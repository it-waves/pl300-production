$ErrorActionPreference = 'Continue'
New-Item -ItemType Directory -Force out | Out-Null
$O = (Resolve-Path out).Path
[Environment]::CurrentDirectory = (Get-Location).Path
Start-Transcript -Path out/transcript.txt -Force
Add-Type -AssemblyName System.Windows.Forms, System.Drawing
function Shot($name) {
  try {
    $b = [System.Windows.Forms.Screen]::PrimaryScreen.Bounds
    $bmp = New-Object System.Drawing.Bitmap $b.Width, $b.Height
    $g = [System.Drawing.Graphics]::FromImage($bmp)
    $g.CopyFromScreen($b.Location, [System.Drawing.Point]::Empty, $b.Size)
    $bmp.Save("$O\$name.png"); $g.Dispose(); $bmp.Dispose()
    "shot $name $($b.Width)x$($b.Height)"
  } catch { "shot $name failed: $_" }
}
"== resolution"
try { Set-DisplayResolution -Width 1920 -Height 1080 -Force -ErrorAction Stop; 'resolution set' } catch { "resolution failed: $_" }
[System.Windows.Forms.Screen]::PrimaryScreen.Bounds.Size
"== install"
$exe = $null
try {
  Invoke-WebRequest 'https://download.microsoft.com/download/8/8/0/880BCA75-79DD-466A-927D-1ABF1F5454B0/PBIDesktopSetup_x64.exe' -OutFile "$env:TEMP\pbi.exe" -ErrorAction Stop
  "downloaded $((Get-Item "$env:TEMP\pbi.exe").Length) bytes"
  $p = Start-Process "$env:TEMP\pbi.exe" -ArgumentList '-quiet','-norestart','ACCEPT_EULA=1' -PassThru -Wait
  "installer exit $($p.ExitCode)"
} catch { "direct route failed: $_" }
$exe = (Get-ChildItem 'C:\Program Files*\Microsoft Power BI Desktop*\bin\PBIDesktop.exe' -ErrorAction SilentlyContinue | Select-Object -First 1).FullName
if (-not $exe) { "trying choco"; choco install powerbi -y --no-progress 2>&1 | Select-Object -Last 10 }
$exe = (Get-ChildItem 'C:\Program Files*\Microsoft Power BI Desktop*\bin\PBIDesktop.exe' -ErrorAction SilentlyContinue | Select-Object -First 1).FullName
if (-not $exe) { "trying winget"; winget install --id Microsoft.PowerBI -e --silent --accept-package-agreements --accept-source-agreements 2>&1 | Select-Object -Last 10 }
$exe = (Get-ChildItem 'C:\Program Files*\Microsoft Power BI Desktop*\bin\PBIDesktop.exe' -ErrorAction SilentlyContinue | Select-Object -First 1).FullName
"exe: $exe"
if ($exe) { "version: $((Get-Item $exe).VersionInfo.ProductVersion)" }
"== ffmpeg"
$ff = (Get-Command ffmpeg -ErrorAction SilentlyContinue).Source
if (-not $ff) { choco install ffmpeg -y --no-progress 2>&1 | Select-Object -Last 3; $env:Path += ';C:\ProgramData\chocolatey\bin'; $ff = (Get-Command ffmpeg -ErrorAction SilentlyContinue).Source }
"ffmpeg: $ff"
"== launch"
Shot 'before'
if ($exe) {
  Start-Process $exe
  if ($ff) { $rec = Start-Process $ff -ArgumentList '-y','-f','gdigrab','-framerate','15','-t','100','-i','desktop','-pix_fmt','yuv420p',"$O\launch.mp4" -PassThru -NoNewWindow -RedirectStandardError "$O\ffmpeg.log" }
  foreach ($t in 25,50,75,100) { Start-Sleep 25; Shot "t$t" }
  if ($rec) { $rec.WaitForExit(30000) | Out-Null }
  Get-Process | Where-Object { $_.Name -match 'PBIDesktop|msmdsrv|WebView' } | Select-Object Name, Id, MainWindowTitle | Format-Table -AutoSize | Out-String
  Get-ChildItem "$env:LOCALAPPDATA\Microsoft\Power BI Desktop" -Recurse -ErrorAction SilentlyContinue | Select-Object -First 30 -ExpandProperty FullName
}
Stop-Transcript
