$ErrorActionPreference = 'Continue'
New-Item -ItemType Directory -Force out | Out-Null
$O = (Resolve-Path out).Path
Start-Transcript -Path "$O\transcript.txt" -Force
. "$PSScriptRoot\lib.ps1"
StartDesktop
"version: $((Get-Item 'C:\Program Files\Microsoft Power BI Desktop\bin\PBIDesktop.exe').VersionInfo.ProductVersion)"
$rec = Rec 'l02_capture' 240
Start-Sleep 2
Shot 'a_home'
[U]::Click(328, 186); Start-Sleep 30     # Blank report
[U]::Click(640, 33); Start-Sleep 2        # teaching bubble, if any
[U]::SetCursorPos(900, 860)
Shot 'b_report_empty'
DumpNames 'names_report.txt'
$ok = ClickByName 'Use sample data' 10
Start-Sleep 6
Shot 'c_sample_dialog'
DumpNames 'names_sample_dialog.txt'
$ok2 = ClickByName 'Load sample data' 10
if (-not $ok2) { ClickByName 'Load' 5 }
Start-Sleep 20
Shot 'c2_navigator'
# Navigator: tick the financials table, then Load
[U]::SetCursorPos(570, 331); Start-Sleep 1; [U]::Click(570, 331); Start-Sleep 4
$cb = FindByName 'Level 2, financials' 10
$on = $false
if ($cb) { try { $tp = $cb.GetCurrentPattern([System.Windows.Automation.TogglePattern]::Pattern); if ($tp.Current.ToggleState -ne 'On') { $tp.Toggle() }; Start-Sleep 2; $on = ($tp.Current.ToggleState -eq 'On'); "toggle state: $($tp.Current.ToggleState)" } catch { "toggle failed: $_" } }
if (-not $on) { [System.Windows.Forms.SendKeys]::SendWait(' '); Start-Sleep 3; "sent space" }
Shot 'c3_financials_ticked'
[U]::SetCursorPos(1162, 837); Start-Sleep 1; $okL = ClickByName 'Load' 5; if (-not $okL) { [U]::Click(1162, 837) }
Start-Sleep 60
[U]::SetCursorPos(900, 860)
Shot 'd_sample_loaded'
DumpNames 'names_loaded.txt'
foreach ($v in @(@('Table view',220),@('Model view',260),@('DAX query view',300),@('TMDL View',340),@('Report view',180))) {
  if (-not (ClickByName $v[0] 4)) { [U]::Click(20, $v[1]) }
  if ($v[0] -eq 'TMDL View') { Start-Sleep 2; [U]::Click(20, 340); Start-Sleep 2 }
  [U]::SetCursorPos(1000, 1000); Start-Sleep 7
  if ($v[0] -eq 'DAX query view') { [U]::Click(1170, 286); Start-Sleep 3 } else { [System.Windows.Forms.SendKeys]::SendWait('{ESC}'); Start-Sleep 2 }
  [U]::SetCursorPos(1000, 1000); Start-Sleep 2; Shot ("e_" + ($v[0] -replace ' ','_'))
}
$rec.WaitForExit(120000) | Out-Null
Stop-Transcript
