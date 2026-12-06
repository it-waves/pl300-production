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


$raw = @"
USE TidewellDB;
SELECT OrderID, OrderDate, Region, Category, Product, Customer, Units, UnitPrice, CAST(Revenue AS nvarchar(20)) AS Revenue INTO dbo.SalesRaw FROM dbo.Sales;
UPDATE dbo.SalesRaw SET Region = NULL WHERE OrderID % 53 = 0;
UPDATE dbo.SalesRaw SET Region = LOWER(Region) WHERE OrderID % 71 = 1;
UPDATE dbo.SalesRaw SET Region = Region + '  ' WHERE OrderID % 89 = 2;
UPDATE dbo.SalesRaw SET Customer = '' WHERE OrderID % 97 = 3;
UPDATE dbo.SalesRaw SET Units = -Units WHERE OrderID % 211 = 4;
UPDATE dbo.SalesRaw SET UnitPrice = NULL WHERE OrderID % 157 = 5;
UPDATE dbo.SalesRaw SET Revenue = 'N/A' WHERE OrderID % 307 = 6;
INSERT dbo.SalesRaw SELECT TOP 8 * FROM dbo.SalesRaw WHERE OrderID % 13 = 0 ORDER BY OrderID;
SELECT COUNT(*) AS RawRows, SUM(CASE WHEN Region IS NULL THEN 1 ELSE 0 END) AS NullRegion, SUM(CASE WHEN Revenue='N/A' THEN 1 ELSE 0 END) AS NA FROM dbo.SalesRaw;
GO
"@
$raw | Out-File 'C:\Tidewell\raw.sql' -Encoding ascii
& $sqlcmd -S 'localhost\SQLEXPRESS' -E -i 'C:\Tidewell\raw.sql' 2>&1 | Write-Host

# ===== Power BI Desktop
StartDesktop
"version: $((Get-Item 'C:\Program Files\Microsoft Power BI Desktop\bin\PBIDesktop.exe').VersionInfo.ProductVersion)"
$rec = Rec 'l10_capture' 1500
Start-Sleep 2
[U]::Click(328, 186); Start-Sleep 30
[U]::Click(640, 33); Start-Sleep 2
Away; Shot 'a_blank'



function ClickEl($el) { $r=$el.Current.BoundingRectangle; [U]::Click([int]($r.X+$r.Width/2),[int]($r.Y+$r.Height/2)) }

function ClickNamedAfter($name,$minY,$minX=0) {
  $cond = New-Object System.Windows.Automation.PropertyCondition([System.Windows.Automation.AutomationElement]::NameProperty, $name)
  $all = (Root).FindAll([System.Windows.Automation.TreeScope]::Descendants, $cond)
  foreach ($e in $all) { $r=$e.Current.BoundingRectangle; Write-Host ("CAND '{0}' {1} {2},{3},{4},{5}" -f $name,$e.Current.ControlType.ProgrammaticName,[int]$r.X,[int]$r.Y,[int]$r.Width,[int]$r.Height); if ($r.Width -gt 0 -and $r.Y -ge $minY -and $r.X -ge $minX) { ClickEl $e; return $true } }
  return $false }
function ClickMenu($prefix,$hoverOnly=$false) {
  $c = New-Object System.Windows.Automation.PropertyCondition([System.Windows.Automation.AutomationElement]::ControlTypeProperty, [System.Windows.Automation.ControlType]::MenuItem)
  $t0=Get-Date
  while (((Get-Date)-$t0).TotalSeconds -lt 5) {
    $all=(Root).FindAll([System.Windows.Automation.TreeScope]::Descendants,$c)
    foreach ($e in $all) { $n=$e.Current.Name; if ($n -like "$prefix,*" -or $n -eq $prefix -or $n -like "$prefix submenu*") { $r=$e.Current.BoundingRectangle; if ($r.Width -gt 0) { Write-Host "MENU '$n' $([int]$r.X),$([int]$r.Y)"; [U]::SetCursorPos([int]($r.X+$r.Width/2),[int]($r.Y+$r.Height/2)); Start-Sleep 1; if (-not $hoverOnly) { [U]::Click([int]($r.X+$r.Width/2),[int]($r.Y+$r.Height/2)) }; return $true } } }
    Start-Sleep -Milliseconds 500 }
  Write-Host "NO MENU $prefix"; return $false }
function Header($name) { $c=FindByName $name 4; if ($c) { $r=$c.Current.BoundingRectangle; [U]::Click([int]($r.X+$r.Width/2),[int]($r.Y+$r.Height/2)) } else { Write-Host "NO HEADER $name" } }
# ===== L10: cleaning and import errors
ClickByName 'SQL Server' 8; Start-Sleep 6
ClickAny @('No thanks') 3; Start-Sleep 6
$srv = FindByName 'Server' 3; if ($srv) { try { $srv.SetFocus() } catch {} }
Keys 'localhost\SQLEXPRESS'; Start-Sleep 1; Keys '{TAB}'; Start-Sleep 1; Keys 'TidewellDB'; Start-Sleep 2
ClickAny @('OK') 5; Start-Sleep 12
ClickAny @('Connect') 5; Start-Sleep 12
ClickAny @('OK') 4; Start-Sleep 15
$it = FindByName 'SalesRaw' 5; if ($it) { ClickEl $it; Start-Sleep 3; Keys ' '; Start-Sleep 6 }
ClickAny @('Transform Data','Transform data') 6; Start-Sleep 25
$pq = FindByName 'Untitled - Power Query Editor' 10
if ($pq) { try { $wp=$pq.GetCurrentPattern([System.Windows.Automation.WindowPattern]::Pattern); $wp.SetWindowVisualState([System.Windows.Automation.WindowVisualState]::Maximized) } catch {} }
Start-Sleep 3
ClickAny @('View') 5; Start-Sleep 2
ClickAny @('Column quality') 4; Start-Sleep 2; ClickAny @('Column profile') 4; Start-Sleep 2
[U]::Click(286,1011); Start-Sleep 2; [U]::Click(286,1018); Start-Sleep 12
Away; Shot 'a1_start'

# --- 1. Revenue to Decimal Number -> errors
Header 'Revenue'; Start-Sleep 3
$c=FindByName 'Revenue' 4; $r=$c.Current.BoundingRectangle; $hx=[int]($r.X+$r.Width/2); $hy=[int]($r.Y+$r.Height/2)
[U]::SetCursorPos($hx,$hy); Start-Sleep 1; [U]::mouse_event(8,0,0,0,0); [U]::mouse_event(16,0,0,0,0); Start-Sleep 2
Shot 'b1_context_menu'
DumpNames 'names_context.txt'
ClickMenu 'Change Type' $true | Out-Null; Start-Sleep 2
Shot 'b1_type_menu'
DumpNames 'names_type_menu.txt'
ClickMenu 'Decimal Number' | Out-Null
Start-Sleep 10
Away; Shot 'b2_revenue_errors'
DumpNames 'names_rev_errors.txt'

# --- 2. Close & Apply with errors
ClickAny @('Home') 3 | Out-Null; Start-Sleep 2
ClickAny @('Close & Apply','Close &Apply') 6; Start-Sleep 30
Away; Shot 'c1_load_errors'
DumpNames 'names_load_errors.txt'
if (-not (ClickAny @('View errors') 8)) { ClickAny @('Transform data') 5 | Out-Null }; Start-Sleep 20
$pq = FindByName 'Untitled - Power Query Editor' 10
if ($pq) { try { $wp=$pq.GetCurrentPattern([System.Windows.Automation.WindowPattern]::Pattern); $wp.SetWindowVisualState([System.Windows.Automation.WindowVisualState]::Maximized) } catch {} }
Start-Sleep 5; Away; Shot 'c2_errors_query'
DumpNames 'names_errors_query.txt'

# --- 3. Replace Errors on Revenue
ClickAny @('SalesRaw') 4 | Out-Null; Start-Sleep 4
Header 'Revenue'; Start-Sleep 3
ClickAny @('Transform') 4 | Out-Null; Start-Sleep 2
Away; Shot 'd0_transform_tab'
DumpNames 'names_transform_tab.txt'
$rv = FindByName 'Replace Values' 3
if ($rv) { $r=$rv.Current.BoundingRectangle; [U]::Click([int]($r.X+$r.Width-8),[int]($r.Y+$r.Height/2)) }
Start-Sleep 2; Away; Shot 'd1_replace_menu'
DumpNames 'names_replace_menu.txt'
ClickMenu 'Replace Errors' | Out-Null; Start-Sleep 3
Away; Shot 'd2_replace_errors_dialog'
DumpNames 'names_replace_errors.txt'
Keys 'null'; Start-Sleep 1; Away; Shot 'd3_typed'
ClickNamedAfter 'OK' 300 900 | Out-Null; Start-Sleep 8
Away; Shot 'd4_errors_fixed'

# --- 4. Region: Trim, Capitalize Each Word
Header 'Region'; Start-Sleep 3
$fm = FindByName 'Format' 3
if ($fm) { ClickEl $fm } ; Start-Sleep 2
Away; Shot 'e1_format_menu'
DumpNames 'names_format_menu.txt'
ClickMenu 'Trim' | Out-Null; Start-Sleep 6
$fm = FindByName 'Format' 3; if ($fm) { ClickEl $fm }; Start-Sleep 2
ClickMenu 'Capitalize Each Word' | Out-Null; Start-Sleep 8
Away; Shot 'e2_region_clean'

# --- 5. Replace null Region with Unknown
$rv = FindByName 'Replace Values' 3
if ($rv) { ClickEl $rv }; Start-Sleep 3
Away; Shot 'f1_replace_dialog'
DumpNames 'names_replace_dialog.txt'
Keys 'null'; Keys '{TAB}'; Start-Sleep 1; Keys 'Unknown'; Start-Sleep 1
Away; Shot 'f2_replace_typed'
ClickNamedAfter 'OK' 300 900 | Out-Null; Start-Sleep 8
Away; Shot 'f3_region_unknown'

# --- 6. Remove duplicates on OrderID
ClickAny @('Home') 3 | Out-Null; Start-Sleep 2
Header 'OrderID'; Start-Sleep 3
$rr = FindByName 'Remove Rows' 3
if ($rr) { ClickEl $rr }; Start-Sleep 2
Away; Shot 'g1_remove_rows_menu'
DumpNames 'names_remove_rows.txt'
ClickMenu 'Remove Duplicates' | Out-Null; Start-Sleep 8
Away; Shot 'g2_dupes_removed'

# --- 7. Units absolute value
Header 'Units'; Start-Sleep 3
ClickAny @('Transform') 4 | Out-Null; Start-Sleep 2
$sc = FindByName 'Scientific' 3; if ($sc) { ClickEl $sc }; Start-Sleep 2
Away; Shot 'h1_scientific_menu'
DumpNames 'names_scientific.txt'
ClickMenu 'Absolute Value' | Out-Null; Start-Sleep 8
Away; Shot 'h2_units_abs'
DumpNames 'names_final_steps.txt'

# --- 8. Close & Apply again
ClickAny @('Home') 3 | Out-Null; Start-Sleep 2
ClickAny @('Close & Apply','Close &Apply') 6; Start-Sleep 35
Away; Shot 'i1_loaded_clean'
DumpNames 'names_loaded_clean.txt'

$rec.WaitForExit(5000) | Out-Null
Stop-Transcript
