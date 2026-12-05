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
$FieldRow=@{Category=0;Customer=1;OrderDate=2;OrderID=3;Product=4;Region=5;Revenue=6;UnitPrice=7;Units=8}
function Tick($field) { $y = 274 + 24*$FieldRow[$field]; "tick $field at 1791,$y"; [U]::SetCursorPos(1791,$y); Start-Sleep 1; [U]::Click(1791, $y) }
function Blank { [U]::Click(1347, 930); Start-Sleep 3 }
function Drag($x1,$y1,$x2,$y2) {
  [U]::SetCursorPos($x1,$y1); Start-Sleep -Milliseconds 400; [U]::mouse_event(2,0,0,0,0); Start-Sleep -Milliseconds 200
  for ($i=1; $i -le 25; $i++) { [U]::SetCursorPos([int]($x1+($x2-$x1)*$i/25), [int]($y1+($y2-$y1)*$i/25)); Start-Sleep -Milliseconds 30 }
  Start-Sleep -Milliseconds 200; [U]::mouse_event(4,0,0,0,0); Start-Sleep 1
}
function SelRect {
  $ab = FindByName 'Visual action buttons' 3; if (-not $ab) { "no action buttons"; return $null }
  $b = $ab.Current.BoundingRectangle
  $cond = New-Object System.Windows.Automation.PropertyCondition([System.Windows.Automation.AutomationElement]::ControlTypeProperty, [System.Windows.Automation.ControlType]::Group)
  foreach ($g in (Root).FindAll([System.Windows.Automation.TreeScope]::Descendants, $cond)) {
    $r=$g.Current.BoundingRectangle; $n=$g.Current.Name
    if ($n -eq 'Power BI Report' -or $n -eq 'Visual action buttons') { continue }
    if ([math]::Abs($r.X-($b.X-11)) -le 4 -and [math]::Abs($r.Y-($b.Y-11)) -le 4 -and [math]::Abs($r.Width-($b.Width+22)) -le 6) { return $r }
  }
  "no exact group for buttons at $($b.X),$($b.Y),$($b.Width)"; return $null
}
# page px (1280x720) -> screen
function PX($v) { [int](41 + $v*1316/1280) }
function PY($v) { [int](195 + $v*742/720) }
function Place($tx,$ty,$tw,$th) {
  $r = SelRect; if (-not $r) { "no selection rect"; return }
  "rect $($r.X),$($r.Y),$($r.Width),$($r.Height)"
  $gx=[int]($r.X+$r.Width*0.3); $gy=[int]($r.Y+$r.Height*0.5)
  Drag $gx $gy ([int]((PX $tx)+$r.Width*0.3)) ([int]((PY $ty)+$r.Height*0.5))
  Start-Sleep 2
  $r2 = SelRect; if (-not $r2) { "lost selection"; return }
  "moved $($r2.X),$($r2.Y)"
  Drag ([int]($r2.X+$r2.Width-2)) ([int]($r2.Y+$r2.Height-2)) (PX ($tx+$tw)) (PY ($ty+$th))
  Start-Sleep 2
}

# --- visual 1: Revenue -> card (wide, top)
Tick 'Revenue'; Start-Sleep 8
Away; Shot 'h1_revenue_column'
ClickByName 'Card' 5; Start-Sleep 6
Away; Shot 'h2_card'
Place 270 20 990 160; Away; Shot 'h3_card_placed'

# --- visual 2: Region + Revenue -> column (bottom left)
Blank; Away; Shot 'i0_blank'
Tick 'Region'; Start-Sleep 5
Tick 'Revenue'; Start-Sleep 8
Away; Shot 'i1_table'
ClickByName 'Clustered column chart' 5; Start-Sleep 6
Away; Shot 'i1_column'
Place 270 200 480 500; Away; Shot 'i2_column_placed'

# --- visual 3: OrderDate + Revenue -> line (bottom right)
Blank
Tick 'OrderDate'; Start-Sleep 6
Away; Shot 'j0_date'
DumpNames 'names_date.txt'
Tick 'Revenue'; Start-Sleep 8
Away; Shot 'j1_date_revenue'
ClickByName 'Line chart' 5; Start-Sleep 6
Away; Shot 'j2_line'
Place 770 200 490 500; Away; Shot 'j3_line_placed'
ClickByName 'Data / Drill' 5; Start-Sleep 3
DumpNames 'names_drilltab.txt'
Shot 'j4_drilltab'
for ($k=0; $k -lt 2; $k++) { ClickAny @('Next level','Go to the next level in the hierarchy','Go to next level','Go to the next level') 4; Start-Sleep 5 }
Away; Shot 'j5_months'
ClickByName 'Home' 5; Start-Sleep 3

# --- visual 4: Category -> slicer (left column)
Blank
Tick 'Category'; Start-Sleep 6
ClickByName 'Slicer' 5; Start-Sleep 6
Away; Shot 'k1_slicer'
Place 20 20 230 680; Away; Shot 'k2_slicer_placed'
Blank; Away; Shot 'k3_report'
DumpNames 'names_report_done.txt'
ClickByName 'Tents' 4; Start-Sleep 6
Away; Shot 'k4_tents'
ClickByName 'Tents' 4; Start-Sleep 4
# cross-filter: click a column
[U]::Click((PX 330), (PY 640)); Start-Sleep 6
Away; Shot 'k5_crossfilter'
[U]::Click((PX 330), (PY 640)); Start-Sleep 4
Blank; Away; Shot 'k6_final'

# --- save
[System.Windows.Forms.SendKeys]::SendWait('^s'); Start-Sleep 6
Shot 'l1_save_dialog'
DumpNames 'names_save.txt'
[System.Windows.Forms.SendKeys]::SendWait('Tidewell sales'); Start-Sleep 2
Shot 'l2_save_typed'
[System.Windows.Forms.SendKeys]::SendWait('{ENTER}'); Start-Sleep 12
Away; Shot 'l3_saved'
"pbix in Documents: $(Test-Path "$env:USERPROFILE\Documents\Tidewell sales.pbix")"

$rec.WaitForExit(5000) | Out-Null
Stop-Transcript
