$ErrorActionPreference = 'Continue'
New-Item -ItemType Directory -Force out | Out-Null
$O = (Resolve-Path out).Path
Start-Transcript -Path "$O\transcript.txt" -Force
. "$PSScriptRoot\lib.ps1"
function Away { [U]::SetCursorPos(1000, 1040) }
function Keys($k) { [System.Windows.Forms.SendKeys]::SendWait($k) }
function ClickAny($names, $t=5) { foreach ($n in $names) { if (FindByName $n 1) { return (ClickByName $n $t) } }; Write-Host "NONE OF: $($names -join ' | ')"; return $false }

# ===== SQL Server Express + TidewellDB
New-Item -ItemType Directory -Force 'C:\Tidewell' | Out-Null
Copy-Item "$PSScriptRoot\data\tidewell_sales.csv" 'C:\Tidewell\' -Force
$t0=Get-Date
choco install sql-server-express -y --no-progress | Select-Object -Last 3
Write-Host "sql install took $([int]((Get-Date)-$t0).TotalSeconds)s"
Get-Service | Where-Object { $_.Name -like 'MSSQL*' } | Format-Table Name,Status -AutoSize | Out-String | Write-Host
$sqlcmd = (Get-Command sqlcmd -ErrorAction SilentlyContinue).Source
if (-not $sqlcmd) { $sqlcmd = (Get-ChildItem 'C:\Program Files\Microsoft SQL Server' -Recurse -Filter SQLCMD.EXE -ErrorAction SilentlyContinue | Select-Object -First 1).FullName }
Write-Host "sqlcmd: $sqlcmd"
$sql = @"
CREATE DATABASE TidewellDB;
GO
USE TidewellDB;
CREATE TABLE dbo.Sales (OrderID int PRIMARY KEY, OrderDate date, Region nvarchar(20), Category nvarchar(30), Product nvarchar(50), Customer nvarchar(100), Units int, UnitPrice decimal(10,2), Revenue decimal(12,2));
BULK INSERT dbo.Sales FROM 'C:\Tidewell\tidewell_sales.csv' WITH (FORMAT='CSV', FIRSTROW=2, FIELDQUOTE='"', ROWTERMINATOR='0x0a');
CREATE TABLE dbo.Products (Product nvarchar(50) PRIMARY KEY, Category nvarchar(30), UnitPrice decimal(10,2), UnitCost decimal(10,2));
INSERT dbo.Products VALUES ('Trailhead 2P Tent','Tents',189,98),('Summit 4P Tent','Tents',329,171),('Basecamp 6P Tent','Tents',459,248),('Ridge 35L Pack','Backpacks',119,55),('Canyon 55L Pack','Backpacks',179,86),('Trail Runner','Footwear',129,61),('Alpine Hiking Boot','Footwear',189,92),('Storm Shell Jacket','Clothing',159,70),('Thermal Fleece','Clothing',79,33),('Quick-Dry Shirt','Clothing',39,15),('Headlamp 400','Accessories',35,14),('Water Filter','Accessories',49,21),('Trekking Poles','Accessories',69,29);
SELECT COUNT(*) AS SalesRows, SUM(Revenue) AS Revenue FROM dbo.Sales;
GO
"@
$sql | Out-File 'C:\Tidewell\setup.sql' -Encoding ascii
& $sqlcmd -S 'localhost\SQLEXPRESS' -E -i 'C:\Tidewell\setup.sql' 2>&1 | Write-Host

# ===== Power BI Desktop
StartDesktop
"version: $((Get-Item 'C:\Program Files\Microsoft Power BI Desktop\bin\PBIDesktop.exe').VersionInfo.ProductVersion)"
$rec = Rec 'l08_capture' 900
Start-Sleep 2
[U]::Click(328, 186); Start-Sleep 30
[U]::Click(640, 33); Start-Sleep 2
Away; Shot 'a_blank'


# ===== L08 discovery: Power Query parameters
ClickByName 'SQL Server' 8; Start-Sleep 6
ClickAny @('No thanks') 3; Start-Sleep 6
$srv = FindByName 'Server' 3; if ($srv) { try { $srv.SetFocus() } catch {} }
Keys 'localhost\SQLEXPRESS'; Start-Sleep 1; Keys '{TAB}'; Start-Sleep 1; Keys 'TidewellDB'; Start-Sleep 2
ClickAny @('OK') 5; Start-Sleep 12
ClickAny @('Connect') 5; Start-Sleep 12
ClickAny @('OK') 4; Start-Sleep 15
[U]::Click(632, 357); Start-Sleep 3; Keys ' '; Start-Sleep 6
Away; Shot 'b1_nav'
ClickAny @('Transform Data','Transform data') 6; Start-Sleep 25
# maximize the Power Query Editor
$pq = FindByName 'Untitled - Power Query Editor' 10
if ($pq) { try { $wp=$pq.GetCurrentPattern([System.Windows.Automation.WindowPattern]::Pattern); $wp.SetWindowVisualState([System.Windows.Automation.WindowVisualState]::Maximized) } catch { Write-Host "max failed $_" } }
Start-Sleep 3
Away; Shot 'c1_pq_editor'
DumpNames 'names_pq.txt'

function Lit($t) { ($t -replace '([\+\^%~\(\)\{\}\[\]])','{$1}') }
function ClickEl($el) { $r=$el.Current.BoundingRectangle; [U]::Click([int]($r.X+$r.Width/2),[int]($r.Y+$r.Height/2)) }
function FindTyped($name,$type,$timeout=5) {
  $c1 = New-Object System.Windows.Automation.PropertyCondition([System.Windows.Automation.AutomationElement]::NameProperty, $name)
  $c2 = New-Object System.Windows.Automation.PropertyCondition([System.Windows.Automation.AutomationElement]::ControlTypeProperty, $type)
  $c = New-Object System.Windows.Automation.AndCondition($c1,$c2)
  $t0=Get-Date; while (((Get-Date)-$t0).TotalSeconds -lt $timeout) { $e=(Root).FindFirst([System.Windows.Automation.TreeScope]::Descendants,$c); if ($e) { return $e }; Start-Sleep -Milliseconds 500 }; return $null }
function FillEdit($name,$text) { $e=FindTyped $name ([System.Windows.Automation.ControlType]::Edit); if ($e) { ClickEl $e; Start-Sleep 1; Keys '^a'; Keys (Lit $text); Start-Sleep 1; return $true } else { Write-Host "NO EDIT $name"; return $false } }
function PickType($typ) {
  [U]::Click(1000,451); Start-Sleep 2; Shot "x_typelist_$($typ -replace '\W','')"
  $cond = New-Object System.Windows.Automation.PropertyCondition([System.Windows.Automation.AutomationElement]::NameProperty, $typ)
  $all = (Root).FindAll([System.Windows.Automation.TreeScope]::Descendants, $cond)
  $hit = $null; foreach ($e in $all) { $r=$e.Current.BoundingRectangle; Write-Host "cand $typ $($e.Current.ControlType.ProgrammaticName) $([int]$r.X),$([int]$r.Y)"; if ($r.Y -gt 455 -and $r.X -gt 880 -and $r.X -lt 1250 -and -not $hit) { $hit=$e } }
  if ($hit) { ClickEl $hit } else { DumpNames "names_typelist.txt"; Keys '{ESC}' }
  Start-Sleep 1 }
function NewParam($name,$desc,$typ,$val,$shot) {
  ClickByName 'New' 5; Start-Sleep 2
  FillEdit 'Name' $name | Out-Null
  FillEdit 'Description' $desc | Out-Null
  PickType $typ
  FillEdit 'Current Value' $val | Out-Null
  Keys '{TAB}'; Start-Sleep 1
  Away; Shot $shot
}
ClickAny @('Manage Parameters','Manage parameters') 6; Start-Sleep 4
Away; Shot 'c2_manage_dialog'
NewParam 'ServerName' 'SQL Server instance to connect to' 'Text' 'localhost\SQLEXPRESS' 'd1_param_server'
DumpNames 'names_param1.txt'
NewParam 'DatabaseName' 'Database on that server' 'Text' 'TidewellDB' 'd2_param_db'
NewParam 'StartDate' 'First order date to load' 'Date' '7/1/2025' 'd3_param_date'
DumpNames 'names_param3.txt'
ClickAny @('OK') 5; Start-Sleep 6
Away; Shot 'e1_params_created'
DumpNames 'names_after_params.txt'

ClickByName 'Sales' 5; Start-Sleep 3
# ===== filter rows with StartDate through the column filter
Away; Shot 'g0_navigation'
[U]::Click(520,190); Start-Sleep 3
Away; Shot 'g1_filter_menu'
DumpNames 'names_filter_menu.txt'
ClickAny @('Date Filters') 4; Start-Sleep 2
Away; Shot 'g2_date_filters'
DumpNames 'names_date_filters.txt'
Keys '{RIGHT}'; Start-Sleep 1; Keys '{DOWN}{DOWN}'; Start-Sleep 1; Away; Shot 'g2b_after_focus'; Keys '{ENTER}'; Start-Sleep 5
Away; Shot 'g3_filter_dialog'
DumpNames 'names_filter_dialog.txt'
function ClickNamedAfter($name,$minY,$minX=0) {
  $cond = New-Object System.Windows.Automation.PropertyCondition([System.Windows.Automation.AutomationElement]::NameProperty, $name)
  $all = (Root).FindAll([System.Windows.Automation.TreeScope]::Descendants, $cond)
  foreach ($e in $all) { $r=$e.Current.BoundingRectangle; Write-Host ("CAND '{0}' {1} {2},{3},{4},{5}" -f $name,$e.Current.ControlType.ProgrammaticName,[int]$r.X,[int]$r.Y,[int]$r.Width,[int]$r.Height); if ($r.Width -gt 0 -and $r.Y -ge $minY -and $r.X -ge $minX) { ClickEl $e; return $true } }
  return $false }
[U]::Click(723,517); Start-Sleep 2
Away; Shot 'g4_operator_list'
DumpNames 'names_operator_list.txt'
if (-not (ClickNamedAfter 'is after or equal to' 520 600)) { Keys '{ESC}' }
Start-Sleep 2
[U]::Click(839,517); Start-Sleep 2
Away; Shot 'g5_input_type'
DumpNames 'names_input_type.txt'
if (-not (ClickNamedAfter 'Parameter' 520 600)) { Keys '{ESC}' }
Start-Sleep 2
Away; Shot 'g6_param_mode'
[U]::Click(945,517); Start-Sleep 2
Away; Shot 'g7_param_list'
DumpNames 'names_param_list.txt'
if (-not (ClickNamedAfter 'StartDate' 520 850)) { Keys '{ESC}' }
Start-Sleep 2
Away; Shot 'g8_filter_ready'
ClickNamedAfter 'OK' 600 1100 | Out-Null; Start-Sleep 10
Away; Shot 'g9_filtered'
DumpNames 'names_filtered.txt'
# ===== use the parameters in the Source step
ClickByName 'Source' 5; Start-Sleep 4
Away; Shot 'f1_source_step'
$fb = FindTyped 'Formula Bar' ([System.Windows.Automation.ControlType]::Edit) 3
if (-not $fb) { $fb = FindByName 'Formula bar' 3 }
if ($fb) { ClickEl $fb } else { Write-Host 'NO FORMULA BAR'; [U]::Click(800,262) }
Start-Sleep 1; Keys '^a'; Start-Sleep 1
Keys (Lit '= Sql.Database(ServerName, DatabaseName)'); Start-Sleep 2
Away; Shot 'f2_source_typed'
Keys '{ENTER}'; Start-Sleep 10
Away; Shot 'f3_source_done'
DumpNames 'names_source.txt'

[U]::Click(1716,356); Start-Sleep 3; [U]::Click(1716,356); Start-Sleep 6
Away; Shot 'f4_last_step'
Keys '{ESC}'; Start-Sleep 2
ClickAny @('Close & Apply','Close &Apply') 6; Start-Sleep 25
ClickAny @('No thanks') 2
Away; Shot 'h1_report'
$FieldRow=@{Category=0;Customer=1;OrderDate=2;OrderID=3;Product=4;Region=5;Revenue=6;UnitPrice=7;Units=8}
ClickByName 'Sales' 5; Start-Sleep 3
[U]::SetCursorPos(1791,418); Start-Sleep 1; [U]::Click(1791,418); Start-Sleep 5
ClickByName 'Card' 5; Start-Sleep 5
Away; Shot 'h2_card'
DumpNames 'names_report.txt'
# Edit parameters from the report: Transform data split button, lower half
$td = FindByName 'Transform data' 5
if ($td) { $r=$td.Current.BoundingRectangle; Write-Host "TD $($r.X),$($r.Y),$($r.Width),$($r.Height)"; [U]::Click([int]($r.X+$r.Width/2),[int]($r.Y+$r.Height-12)) }
Start-Sleep 3; Away; Shot 'i1_td_menu'
DumpNames 'names_td_menu.txt'
ClickAny @('Edit parameters','Edit Parameters') 4; Start-Sleep 5
Keys '{TAB}'; Start-Sleep 2; Away; Shot 'i2_edit_params'
DumpNames 'names_edit_params.txt'
[U]::Click(800,578); Start-Sleep 1; Keys '^a'; Keys '10/1/2025'; Start-Sleep 1; Keys '{TAB}'; Start-Sleep 1
Away; Shot 'i3_new_date'
ClickNamedAfter 'OK' 600 1100 | Out-Null; Start-Sleep 6
Away; Shot 'i4_pending'
DumpNames 'names_pending.txt'
ClickAny @('Apply changes','Apply Changes') 5; Start-Sleep 30
Away; Shot 'i5_applied'
$sd = FindByName 'StartDate' 3
$eds = (Root).FindAll([System.Windows.Automation.TreeScope]::Descendants, (New-Object System.Windows.Automation.PropertyCondition([System.Windows.Automation.AutomationElement]::ControlTypeProperty,[System.Windows.Automation.ControlType]::Edit)))
foreach ($e in $eds) { $r=$e.Current.BoundingRectangle; Write-Host ("ED '{0}' {1},{2},{3},{4}" -f $e.Current.Name,[int]$r.X,[int]$r.Y,[int]$r.Width,[int]$r.Height) }

$rec.WaitForExit(5000) | Out-Null
Stop-Transcript
