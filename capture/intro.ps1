$ErrorActionPreference = 'Continue'
New-Item -ItemType Directory -Force out | Out-Null
$O = (Resolve-Path out).Path
Start-Transcript -Path "$O\transcript.txt" -Force
Add-Type -AssemblyName System.Windows.Forms, System.Drawing
Add-Type @"
using System; using System.Runtime.InteropServices;
public class U { [DllImport("user32.dll")] public static extern bool SetCursorPos(int x,int y);
 [DllImport("user32.dll")] public static extern void mouse_event(int f,int x,int y,int d,int e);
 [DllImport("user32.dll")] public static extern bool ShowWindow(IntPtr h,int c);
 [DllImport("user32.dll")] public static extern bool SetForegroundWindow(IntPtr h);
 public static void Click(int x,int y){SetCursorPos(x,y);System.Threading.Thread.Sleep(120);mouse_event(2,0,0,0,0);mouse_event(4,0,0,0,0);} }
"@
function Shot($name) { $b=[System.Windows.Forms.Screen]::PrimaryScreen.Bounds; $bmp=New-Object System.Drawing.Bitmap $b.Width,$b.Height; $g=[System.Drawing.Graphics]::FromImage($bmp); $g.CopyFromScreen($b.Location,[System.Drawing.Point]::Empty,$b.Size); $bmp.Save("$O\$name.png"); $g.Dispose(); $bmp.Dispose(); "shot $name" }
Set-DisplayResolution -Width 1920 -Height 1080 -Force
# hide every console window so only the app shows
Get-Process | Where-Object { $_.MainWindowHandle -ne 0 -and $_.Name -match 'WindowsTerminal|conhost|cmd|pwsh|powershell' } | ForEach-Object { [U]::ShowWindow($_.MainWindowHandle, 6) | Out-Null }
Invoke-WebRequest 'https://download.microsoft.com/download/8/8/0/880BCA75-79DD-466A-927D-1ABF1F5454B0/PBIDesktopSetup_x64.exe' -OutFile "$env:TEMP\pbi.exe"
Start-Process "$env:TEMP\pbi.exe" -ArgumentList '-quiet','-norestart','ACCEPT_EULA=1' -Wait
$exe = 'C:\Program Files\Microsoft Power BI Desktop\bin\PBIDesktop.exe'
"version: $((Get-Item $exe).VersionInfo.ProductVersion)"
choco install ffmpeg -y --no-progress | Select-Object -Last 1
$ff = 'C:\ProgramData\chocolatey\bin\ffmpeg.exe'
Get-Process | Where-Object { $_.MainWindowHandle -ne 0 -and $_.Name -match 'WindowsTerminal|conhost|cmd|pwsh|powershell' } | ForEach-Object { [U]::ShowWindow($_.MainWindowHandle, 6) | Out-Null }
$p = Start-Process $exe -PassThru
Start-Sleep 70
$p.Refresh(); [U]::ShowWindow($p.MainWindowHandle, 3) | Out-Null; [U]::SetForegroundWindow($p.MainWindowHandle) | Out-Null
[U]::SetCursorPos(960, 700)
Start-Sleep 3
Shot 'home_raw'
$rec = Start-Process $ff -ArgumentList '-y','-f','gdigrab','-framerate','30','-draw_mouse','1','-i','desktop','-c:v','libx264','-preset','veryfast','-crf','16','-pix_fmt','yuv420p','-t','75',"$O\intro_capture.mp4" -PassThru -NoNewWindow -RedirectStandardError "$O\ffmpeg.log"
Start-Sleep 4
[U]::Click(1889, 77)      # close the sign-in tip
Start-Sleep 3
[U]::Click(1894, 58)      # close the event banner
Start-Sleep 2
[U]::SetCursorPos(1300, 860)
Start-Sleep 2
Shot 'home_clean'
Start-Sleep 6
[U]::Click(328, 233)      # Blank report
Start-Sleep 30
[U]::Click(640, 33)       # close the Direct Lake teaching bubble
Start-Sleep 2
[U]::SetCursorPos(900, 860)
Start-Sleep 2
Shot 'report_view'
[U]::SetCursorPos(960, 540)
Start-Sleep 25
Shot 'report_view_late'
$rec.WaitForExit(40000) | Out-Null
Stop-Transcript
