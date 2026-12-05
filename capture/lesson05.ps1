$ErrorActionPreference = 'Continue'
New-Item -ItemType Directory -Force out | Out-Null
$O = (Resolve-Path out).Path
Start-Transcript -Path "$O\transcript.txt" -Force
. "$PSScriptRoot\lib.ps1"
New-Item -ItemType Directory -Force 'C:\Tidewell\Monthly' | Out-Null
Copy-Item "$PSScriptRoot\data\tidewell_reference.xlsx" 'C:\Tidewell\' -Force
Copy-Item "$PSScriptRoot\data\monthly\*.csv" 'C:\Tidewell\Monthly\' -Force
function Away { [U]::SetCursorPos(1000, 1040) }
function Keys($k) { [System.Windows.Forms.SendKeys]::SendWait($k) }
function ClickAny($names, $t=5) { foreach ($n in $names) { if (FindByName $n 1) { return (ClickByName $n $t) } }; Write-Host "NONE OF: $($names -join ' | ')"; return $false }
function Toggle($name) { $cb = FindByName $name 8; if ($cb) { try { $tp=$cb.GetCurrentPattern([System.Windows.Automation.TogglePattern]::Pattern); if ($tp.Current.ToggleState -ne 'On') { $tp.Toggle() }; Write-Host "toggled $name -> $($tp.Current.ToggleState)" } catch { Write-Host "toggle fail $name : $_" } } else { Write-Host "no $name" } }
StartDesktop
"version: $((Get-Item 'C:\Program Files\Microsoft Power BI Desktop\bin\PBIDesktop.exe').VersionInfo.ProductVersion)"
$rec = Rec 'l05_capture' 900
Start-Sleep 2
[U]::Click(328, 186); Start-Sleep 30
[U]::Click(640, 33); Start-Sleep 2
Away; Shot 'a_blank'

# ===== 1. Excel workbook
ClickByName 'Excel workbook' 8; Start-Sleep 6
Shot 'b1_after_excel_click'
ClickAny @('No thanks') 3; Start-Sleep 5
Shot 'b2_open_dialog'
Keys 'C:\Tidewell\tidewell_reference.xlsx'; Start-Sleep 2; Keys '{ENTER}'; Start-Sleep 20
Away; Shot 'b3_navigator'
DumpNames 'names_xl_nav.txt'
[U]::Click(637, 330); Start-Sleep 3; Keys ' '; Start-Sleep 3
Away; Shot 'b3b_products'
[U]::Click(633, 356); Start-Sleep 3; Keys ' '; Start-Sleep 4
Away; Shot 'b4_ticked'
ClickByName 'Load' 6; Start-Sleep 35
Away; Shot 'b5_loaded'

# ===== 2. Folder
ClickByName 'Get data' 8; Start-Sleep 4
Shot 'c1_menu'
ClickAny @('More...','More…') 5; Start-Sleep 8
Shot 'c2_more'
ClickAny @('No thanks') 3; Start-Sleep 6
Shot 'c3_getdata_dialog'
DumpNames 'names_getdata_dialog.txt'
Keys 'Folder'; Start-Sleep 4
Shot 'c4_search_folder'
DumpNames 'names_getdata_search.txt'
ClickAny @('Folder') 5; Start-Sleep 2
ClickAny @('Connect') 5; Start-Sleep 6
Shot 'c5_folder_path'
DumpNames 'names_folder_path.txt'
Keys 'C:\Tidewell\Monthly'; Start-Sleep 2
ClickAny @('OK') 5; Start-Sleep 15
Away; Shot 'c6_folder_list'
DumpNames 'names_folder_list.txt'
ClickAny @('Combine') 5; Start-Sleep 4
Shot 'c7_combine_menu'
[U]::Click(1087, 851); Start-Sleep 15
Away; Shot 'c8_combine_dialog'
DumpNames 'names_combine.txt'
ClickAny @('OK') 5; Start-Sleep 45
Away; Shot 'c9_loaded'

# ===== 3. Web
ClickByName 'Get data' 8; Start-Sleep 4
ClickAny @('Web') 5; Start-Sleep 6
Shot 'd1_web_dialog'
DumpNames 'names_web.txt'
Keys 'https://en.wikipedia.org/wiki/List_of_national_parks_of_the_United_States'; Start-Sleep 2
Shot 'd2_url'
ClickAny @('OK') 5; Start-Sleep 12
Away; Shot 'd3_after_ok'
DumpNames 'names_web_access.txt'
ClickAny @('Connect') 5; Start-Sleep 20
Away; Shot 'd4_web_navigator'
DumpNames 'names_web_nav.txt'
Shot 'd4b_nav'
ClickByName 'List of national parks of the United States' 5; Start-Sleep 5; Keys ' '; Start-Sleep 5
Away; Shot 'd5_parks_ticked'
DumpNames 'names_web_nav2.txt'
ClickByName 'Load' 6; Start-Sleep 30
Away; Shot 'd6_loaded'
DumpNames 'names_all_loaded.txt'

# ===== 4. Check in Table view
ClickByName 'Table view' 5; Start-Sleep 6
ClickAny @('Monthly') 5; Start-Sleep 6
Away; Shot 'e1_monthly_table'
DumpNames 'names_tableview.txt'
ClickAny @('List of national parks of the United States') 5; Start-Sleep 6
Away; Shot 'e2_parks_table'
ClickAny @('Targets') 5; Start-Sleep 6
Away; Shot 'e3_targets_table'

# ===== 5. Add a new month to the folder, then Refresh
Copy-Item "$PSScriptRoot\data\extra\sales_2026-01.csv" 'C:\Tidewell\Monthly\' -Force
ClickAny @('Monthly') 5; Start-Sleep 4
ClickByName 'Home' 4; Start-Sleep 2
ClickAny @('Refresh') 5; Start-Sleep 40
Away; Shot 'f1_refreshed'

$rec.WaitForExit(5000) | Out-Null
Stop-Transcript
