# Shared helpers for Power BI Desktop captures on the GitHub Windows runner
Add-Type -AssemblyName System.Windows.Forms, System.Drawing, UIAutomationClient, UIAutomationTypes
Add-Type @"
using System; using System.Runtime.InteropServices;
public class U { [DllImport("user32.dll")] public static extern bool SetCursorPos(int x,int y);
 [DllImport("user32.dll")] public static extern void mouse_event(int f,int x,int y,int d,int e);
 [DllImport("user32.dll")] public static extern bool ShowWindow(IntPtr h,int c);
 [DllImport("user32.dll")] public static extern bool SetForegroundWindow(IntPtr h);
 public static void Click(int x,int y){SetCursorPos(x,y);System.Threading.Thread.Sleep(150);mouse_event(2,0,0,0,0);mouse_event(4,0,0,0,0);} }
"@
function Shot($name) { $b=[System.Windows.Forms.Screen]::PrimaryScreen.Bounds; $bmp=New-Object System.Drawing.Bitmap $b.Width,$b.Height; $g=[System.Drawing.Graphics]::FromImage($bmp); $g.CopyFromScreen($b.Location,[System.Drawing.Point]::Empty,$b.Size); $bmp.Save("$O\$name.png"); $g.Dispose(); $bmp.Dispose(); "shot $name" }
function Root { [System.Windows.Automation.AutomationElement]::RootElement }
function FindByName($name, $timeout=20) {
  $cond = New-Object System.Windows.Automation.PropertyCondition([System.Windows.Automation.AutomationElement]::NameProperty, $name)
  $t0 = Get-Date
  while (((Get-Date) - $t0).TotalSeconds -lt $timeout) {
    $el = (Root).FindFirst([System.Windows.Automation.TreeScope]::Descendants, $cond)
    if ($el) { return $el }
    Start-Sleep -Milliseconds 700
  }
  return $null
}
function ClickByName($name, $timeout=20) {
  $el = FindByName $name $timeout
  if (-not $el) { "NOT FOUND: $name"; return $false }
  $r = $el.Current.BoundingRectangle
  $x = [int]($r.X + $r.Width/2); $y = [int]($r.Y + $r.Height/2)
  "click '$name' at $x,$y"
  [U]::Click($x, $y); return $true
}
function DumpNames($file) {
  $all = (Root).FindAll([System.Windows.Automation.TreeScope]::Descendants, [System.Windows.Automation.Condition]::TrueCondition)
  $all | ForEach-Object { try { $c=$_.Current; if ($c.Name -and $c.BoundingRectangle.Width -gt 0) { "{0}`t{1}`t{2},{3},{4},{5}" -f $c.ControlType.ProgrammaticName,$c.Name,[int]$c.BoundingRectangle.X,[int]$c.BoundingRectangle.Y,[int]$c.BoundingRectangle.Width,[int]$c.BoundingRectangle.Height } } catch {} } | Out-File "$O\$file" -Encoding utf8
}
function HideConsoles { Get-Process | Where-Object { $_.MainWindowHandle -ne 0 -and $_.Name -match 'WindowsTerminal|conhost|cmd|pwsh|powershell' } | ForEach-Object { [U]::ShowWindow($_.MainWindowHandle, 6) | Out-Null } }
function StartDesktop {
  Set-DisplayResolution -Width 1920 -Height 1080 -Force
  HideConsoles
  Invoke-WebRequest 'https://download.microsoft.com/download/8/8/0/880BCA75-79DD-466A-927D-1ABF1F5454B0/PBIDesktopSetup_x64.exe' -OutFile "$env:TEMP\pbi.exe"
  Start-Process "$env:TEMP\pbi.exe" -ArgumentList '-quiet','-norestart','ACCEPT_EULA=1' -Wait
  choco install ffmpeg -y --no-progress | Select-Object -Last 1
  HideConsoles
  $script:p = Start-Process 'C:\Program Files\Microsoft Power BI Desktop\bin\PBIDesktop.exe' -PassThru
  Start-Sleep 70
  $script:p.Refresh(); [U]::ShowWindow($script:p.MainWindowHandle, 3) | Out-Null; [U]::SetForegroundWindow($script:p.MainWindowHandle) | Out-Null
  Start-Sleep 3
  [U]::Click(1889, 77); Start-Sleep 2      # sign-in tip
  [U]::Click(1894, 58); Start-Sleep 2      # event banner
}
function Rec($name, $sec) { Start-Process 'C:\ProgramData\chocolatey\bin\ffmpeg.exe' -ArgumentList '-y','-f','gdigrab','-framerate','30','-draw_mouse','1','-i','desktop','-c:v','libx264','-preset','veryfast','-crf','16','-pix_fmt','yuv420p','-t',"$sec","$O\$name.mp4" -PassThru -NoNewWindow -RedirectStandardError "$O\$name.ffmpeg.log" }
