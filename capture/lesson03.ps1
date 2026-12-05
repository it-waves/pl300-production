$ErrorActionPreference = 'Continue'
New-Item -ItemType Directory -Force out | Out-Null
$O = (Resolve-Path out).Path
Start-Transcript -Path "$O\transcript.txt" -Force
. "$PSScriptRoot\lib.ps1"
New-Item -ItemType Directory -Force 'C:\Tidewell' | Out-Null
Copy-Item "$PSScriptRoot\data\tidewell_sales.csv" 'C:\Tidewell\tidewell_sales.csv' -Force
function Away { [U]::SetCursorPos(1000, 1040) }
function Esc { [System.Windows.Forms.SendKeys]::SendWait('{ESC}') }
function ClickAny($names, $t=5) { foreach ($n in $names) { if (FindByName $n 1) { return (ClickByName $n $t) } }; "NONE OF: $($names -join ' | ')"; return $false }
StartDesktop
"version: $((Get-Item 'C:\Program Files\Microsoft Power BI Desktop\bin\PBIDesktop.exe').VersionInfo.ProductVersion)"
$rec = Rec 'l03_capture' 600
Start-Sleep 2
Shot 'a_home'
[U]::Click(328, 186); Start-Sleep 30     # Blank report
[U]::Click(640, 33); Start-Sleep 2
Away; Shot 'b_report_empty'

# --- Get data > Text/CSV (classic dialog)
ClickByName 'Get data' 8; Start-Sleep 4
Shot 'c_getdata_menu'
ClickByName 'Text/CSV' 8; Start-Sleep 5
Shot 'c2_newexp_popup'
ClickByName 'No thanks' 6; Start-Sleep 6
Shot 'd_open_dialog'
DumpNames 'names_open.txt'
$fn = FindByName 'File name:' 5
if ($fn) { try { $fn.SetFocus() } catch {} }
[System.Windows.Forms.SendKeys]::SendWait('C:\Tidewell\tidewell_sales.csv'); Start-Sleep 2
Shot 'd2_path_typed'
[System.Windows.Forms.SendKeys]::SendWait('{ENTER}'); Start-Sleep 20
Away; Shot 'e_csv_preview'
DumpNames 'names_preview.txt'
ClickByName 'Load' 8; Start-Sleep 40
Away; Shot 'f_loaded'
DumpNames 'names_loaded.txt'

# --- expand the table in the Data pane
ClickAny @('tidewell_sales','tidewell_sales ') 8; Start-Sleep 4
Away; Shot 'g_expanded'
DumpNames 'names_expanded.txt'

# --- Table view row count, then back
ClickByName 'Table view' 5; Start-Sleep 8; Away; Shot 'g2_table_view'
ClickByName 'Report view' 5; Start-Sleep 6; Away

# --- field rows in the Data pane (checkbox x=1791, first row y=274, 24px apart)
$F=@{Category=0;Customer=1;OrderDate=2;OrderID=3;Product=4;Region=5;Revenue=6;UnitPrice=7;Units=8}
function Tick($f, $shift=0) { $y = 274 + 24*($F[$f]+$shift); "tick $f at 1791,$y"; [U]::SetCursorPos(1791,$y); Start-Sleep 1; [U]::Click(1791, $y) }
function Blank { [U]::Click(1250, 900); Start-Sleep 3 }

# --- visual 1: Revenue -> card
Tick 'Revenue'; Start-Sleep 8
Away; Shot 'h1_revenue_column'
DumpNames 'names_visual1.txt'
ClickAny @('Card','Card (new)') 5; Start-Sleep 6
Away; Shot 'h2_card'

# --- visual 2: Region + Revenue -> column
Blank; Shot 'i0_blank'
Tick 'Region'; Start-Sleep 5
Tick 'Revenue'; Start-Sleep 8
Away; Shot 'i_column'

# --- visual 3: OrderDate + Revenue -> line
Blank
Tick 'OrderDate'; Start-Sleep 6
Away; Shot 'j0_date'
DumpNames 'names_date.txt'
Tick 'Revenue'; Start-Sleep 8
Away; Shot 'j1_date_revenue'
ClickAny @('Line chart') 5; Start-Sleep 6
Away; Shot 'j2_line'
DumpNames 'names_visual3.txt'

# --- visual 4: Category -> slicer
Blank
Tick 'Category'; Start-Sleep 6
ClickAny @('Slicer','Slicer (new)') 5; Start-Sleep 6
Away; Shot 'k1_slicer'
DumpNames 'names_visual4.txt'
ClickByName 'Tents' 4; Start-Sleep 6
Away; Shot 'k2_tents'

# --- save
Blank
[System.Windows.Forms.SendKeys]::SendWait('^s'); Start-Sleep 6
Shot 'l1_save_dialog'
DumpNames 'names_save.txt'
[System.Windows.Forms.SendKeys]::SendWait('C:\Tidewell\Tidewell sales.pbix'); Start-Sleep 2
Shot 'l2_save_typed'
[System.Windows.Forms.SendKeys]::SendWait('{ENTER}'); Start-Sleep 12
Away; Shot 'l3_saved'
"pbix: $(Test-Path 'C:\Tidewell\Tidewell sales.pbix')"

$rec.WaitForExit(5000) | Out-Null
Stop-Transcript
