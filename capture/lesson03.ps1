$ErrorActionPreference = 'Continue'
New-Item -ItemType Directory -Force out | Out-Null
$O = (Resolve-Path out).Path
Start-Transcript -Path "$O\transcript.txt" -Force
. "$PSScriptRoot\lib.ps1"
New-Item -ItemType Directory -Force 'C:\Tidewell' | Out-Null
Copy-Item "$PSScriptRoot\data\tidewell_sales.csv" 'C:\Tidewell\tidewell_sales.csv' -Force
StartDesktop
"version: $((Get-Item 'C:\Program Files\Microsoft Power BI Desktop\bin\PBIDesktop.exe').VersionInfo.ProductVersion)"
$rec = Rec 'l03_capture' 420
Start-Sleep 2
Shot 'a_home'
[U]::Click(328, 186); Start-Sleep 30     # Blank report
[U]::Click(640, 33); Start-Sleep 2
[U]::SetCursorPos(1000, 1000)
Shot 'b_report_empty'

# --- Get data > Text/CSV
$ok = ClickByName 'Get data' 8
Start-Sleep 4
Shot 'c_getdata_menu'
DumpNames 'names_getdata.txt'
$ok = ClickByName 'Text/CSV' 8
Start-Sleep 6
Shot 'd_open_dialog'
DumpNames 'names_open.txt'
[System.Windows.Forms.SendKeys]::SendWait('C:\Tidewell\tidewell_sales.csv'); Start-Sleep 2
Shot 'd2_path_typed'
[System.Windows.Forms.SendKeys]::SendWait('{ENTER}'); Start-Sleep 20
[U]::SetCursorPos(1000, 1000)
Shot 'e_csv_preview'
DumpNames 'names_preview.txt'
$ok = ClickByName 'Load' 8
Start-Sleep 40
[U]::SetCursorPos(1000, 1000)
Shot 'f_loaded'
DumpNames 'names_loaded.txt'

# --- expand the table in the Data pane
$ok = ClickByName 'tidewell_sales' 8
Start-Sleep 4
Shot 'g_expanded'
DumpNames 'names_expanded.txt'

# --- first visual: tick Revenue
$ok = ClickByName 'Revenue' 6
Start-Sleep 8
[U]::SetCursorPos(1000, 1000)
Shot 'h_revenue'
DumpNames 'names_visual1.txt'

$rec.WaitForExit(30000) | Out-Null
Stop-Transcript
