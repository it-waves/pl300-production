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
$wide = @"
USE TidewellDB;
CREATE TABLE dbo.RegionTargets (Region nvarchar(20), Jan int, Feb int, Mar int, Apr int);
INSERT dbo.RegionTargets VALUES ('North',42000,40000,45000,47000),('South',38000,37000,41000,43000),('East',35000,36000,39000,40000),('West',30000,31000,33000,35000),('Central',22000,23000,25000,26000);
CREATE TABLE dbo.OrderEvents (EventID int, Payload nvarchar(400));
INSERT dbo.OrderEvents VALUES
(1,'{"orderId":10001,"channel":"Web","customer":{"name":"Smith LLC","city":"Denver"},"items":2}'),
(2,'{"orderId":10002,"channel":"Store","customer":{"name":"Smith LLC","city":"Denver"},"items":5}'),
(3,'{"orderId":10003,"channel":"Web","customer":{"name":"Newton Ltd","city":"Austin"},"items":1}'),
(4,'{"orderId":10004,"channel":"Phone","customer":{"name":"Austin Inc","city":"Seattle"},"items":1}'),
(5,'{"orderId":10005,"channel":"Web","customer":{"name":"Martinez Inc","city":"Boston"},"items":4}');
GO
"@
$wide | Out-File 'C:\Tidewell\wide.sql' -Encoding ascii
& $sqlcmd -S 'localhost\SQLEXPRESS' -E -i 'C:\Tidewell\wide.sql' 2>&1 | Write-Host

# ===== Power BI Desktop
StartDesktop
"version: $((Get-Item 'C:\Program Files\Microsoft Power BI Desktop\bin\PBIDesktop.exe').VersionInfo.ProductVersion)"
$rec = Rec 'l12_capture' 1800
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
function Lit($t) { ($t -replace '([\+\^%~\(\)\{\}\[\]])','{$1}') }
function Header($name) { $c=FindByName $name 4; if ($c) { $r=$c.Current.BoundingRectangle; [U]::Click([int]($r.X+$r.Width/2),[int]($r.Y+$r.Height/2)) } else { Write-Host "NO HEADER $name" } }
# ===== L12: group, unpivot, pivot, transpose, JSON
ClickByName 'SQL Server' 8; Start-Sleep 6
ClickAny @('No thanks') 3; Start-Sleep 6
$srv = FindByName 'Server' 3; if ($srv) { try { $srv.SetFocus() } catch {} }
Keys 'localhost\SQLEXPRESS'; Start-Sleep 1; Keys '{TAB}'; Start-Sleep 1; Keys 'TidewellDB'; Start-Sleep 2
ClickAny @('OK') 5; Start-Sleep 12
ClickAny @('Connect') 5; Start-Sleep 12
ClickAny @('OK') 4; Start-Sleep 15
foreach ($t in @('OrderEvents','RegionTargets','Sales')) { $it = FindByName $t 5; if ($it) { ClickEl $it; Start-Sleep 3; Keys ' '; Start-Sleep 5 } }
Away; Shot 'a0_nav'
ClickAny @('Transform Data','Transform data') 6; Start-Sleep 25
$pq = FindByName 'Untitled - Power Query Editor' 10
if ($pq) { try { $wp=$pq.GetCurrentPattern([System.Windows.Automation.WindowPattern]::Pattern); $wp.SetWindowVisualState([System.Windows.Automation.WindowVisualState]::Maximized) } catch {} }
Start-Sleep 3; Away; Shot 'a1_start'
DumpNames 'names_start.txt'
function ClickLI($name) {
  $c = New-Object System.Windows.Automation.PropertyCondition([System.Windows.Automation.AutomationElement]::ControlTypeProperty, [System.Windows.Automation.ControlType]::ListItem)
  $t0=Get-Date
  while (((Get-Date)-$t0).TotalSeconds -lt 5) {
    foreach ($e in (Root).FindAll([System.Windows.Automation.TreeScope]::Descendants,$c)) { if ($e.Current.Name -eq $name) { $r=$e.Current.BoundingRectangle; if ($r.Width -gt 0) { Write-Host "LI $name $([int]$r.X),$([int]$r.Y)"; [U]::Click([int]($r.X+$r.Width/2),[int]($r.Y+$r.Height/2)); return $true } } }
    Start-Sleep -Milliseconds 400 }
  Write-Host "NO LI $name"; return $false }
function HeaderIcon($col) {
  $c = New-Object System.Windows.Automation.PropertyCondition([System.Windows.Automation.AutomationElement]::ControlTypeProperty, [System.Windows.Automation.ControlType]::Custom)
  foreach ($e in (Root).FindAll([System.Windows.Automation.TreeScope]::Descendants,$c)) { if ($e.Current.Name -like "$col, column header*") { $r=$e.Current.BoundingRectangle; Write-Host "HDR $col $([int]$r.X),$([int]$r.Y),$([int]$r.Width)"; [U]::Click([int]($r.X+$r.Width-10),[int]($r.Y+$r.Height/2)); return $true } }
  Write-Host "NO HDR $col"; return $false }
function SelectCombo($prefix,$item) {
  $c = New-Object System.Windows.Automation.PropertyCondition([System.Windows.Automation.AutomationElement]::ControlTypeProperty, [System.Windows.Automation.ControlType]::ComboBox)
  foreach ($e in (Root).FindAll([System.Windows.Automation.TreeScope]::Descendants,$c)) { if ($e.Current.Name -like "$prefix*") {
    try { $e.GetCurrentPattern([System.Windows.Automation.ExpandCollapsePattern]::Pattern).Expand(); Start-Sleep 2; if (ClickLI $item) { return $true } } catch { Write-Host "EXPAND FAIL $_" }
    try { $e.SetFocus() } catch {}; Start-Sleep 1; Keys '%{DOWN}'; Start-Sleep 2; if (ClickLI $item) { return $true }
    Keys (Lit $item); Start-Sleep 1; Keys '{ENTER}'; Write-Host "TYPED $item"; return $true } }
  Write-Host "NO COMBO $prefix"; return $false }
# --- Group By on Sales
ClickAny @('Sales') 4 | Out-Null; Start-Sleep 4
Header 'Region'; Start-Sleep 2
ClickAny @('Transform') 4 | Out-Null; Start-Sleep 2
ClickAny @('Group By') 4 | Out-Null; Start-Sleep 6
Away; Shot 'b1_group_dialog'
[U]::Click(706,455); Start-Sleep 2; Away; Shot 'b2_group_advanced'
[U]::Click(647,455); Start-Sleep 2
[U]::Click(727,572); Start-Sleep 1; Keys '^a'; Keys 'Total Revenue'; Start-Sleep 1
[U]::Click(930,572); Start-Sleep 2; Away; Shot 'b3_operation_list'
ClickLI 'Sum' | Out-Null; Start-Sleep 2
[U]::Click(1134,572); Start-Sleep 2
ClickLI 'Revenue' | Out-Null; Start-Sleep 2
Away; Shot 'b4_group_filled'
ClickNamedAfter 'OK' 580 1100; Start-Sleep 8
Away; Shot 'b5_grouped'
# --- RegionTargets unpivot
ClickAny @('RegionTargets') 4 | Out-Null; Start-Sleep 5
Away; Shot 'c1_wide'
Header 'Region'; Start-Sleep 2
$up = FindByName 'Unpivot Columns' 3
if ($up) { $r=$up.Current.BoundingRectangle; [U]::Click([int]($r.X+$r.Width-6),[int]($r.Y+$r.Height/2)) }; Start-Sleep 2
Away; Shot 'c2_unpivot_menu'
ClickMenu 'Unpivot Other Columns' | Out-Null; Start-Sleep 6
Away; Shot 'c3_unpivoted'
# --- pivot back
Header 'Attribute'; Start-Sleep 2
ClickAny @('Pivot Column') 4 | Out-Null; Start-Sleep 4
SelectCombo 'Values Column' 'Value' | Out-Null; Start-Sleep 2
$ao=FindByName 'Advanced options' 2; if ($ao) { ClickEl $ao }; Start-Sleep 2
Away; Shot 'd1_pivot_dialog'
ClickNamedAfter 'OK' 550 1100; Start-Sleep 7
Away; Shot 'd2_pivoted'
# --- transpose
ClickAny @('Transform') 4 | Out-Null; Start-Sleep 2
ClickAny @('Transpose') 4 | Out-Null; Start-Sleep 6
Away; Shot 'e1_transposed'
ClickAny @('Use First Row as Headers') 4 | Out-Null; Start-Sleep 5
Away; Shot 'e2_headers'
# --- JSON
ClickAny @('OrderEvents') 4 | Out-Null; Start-Sleep 5
Header 'Payload'; Start-Sleep 2
Away; Shot 'f1_events'
$pa = FindByName 'Parse' 3; if ($pa) { ClickEl $pa }; Start-Sleep 2
Away; Shot 'f2_parse_menu'
ClickMenu 'JSON' | Out-Null; Start-Sleep 6
Away; Shot 'f3_parsed'
HeaderIcon 'Payload' | Out-Null; Start-Sleep 3
Away; Shot 'f4_expand_menu'
DumpNames 'names_expand.txt'
ClickAny @('OK') 3 | Out-Null; Start-Sleep 6
Away; Shot 'f5_expanded'
HeaderIcon 'Payload.customer' | Out-Null; Start-Sleep 3
Away; Shot 'f6_expand_customer'
ClickAny @('OK') 3 | Out-Null; Start-Sleep 6
Away; Shot 'f7_final'

$rec.WaitForExit(5000) | Out-Null
Stop-Transcript
