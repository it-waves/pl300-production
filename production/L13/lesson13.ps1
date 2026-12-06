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
SELECT TOP 240 OrderID+100000 AS OrderID, DATEADD(year,-1,OrderDate) AS OrderDate, Region, Category, Product, Customer, Units, UnitPrice, Revenue INTO dbo.Sales2024 FROM dbo.Sales ORDER BY OrderID;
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
$rec = Rec 'l13_capture' 1800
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
# ===== L13: reference/duplicate, merge, append, load
function RClick($x,$y) { [U]::SetCursorPos($x,$y); Start-Sleep -Milliseconds 300; [U]::mouse_event(8,0,0,0,0); Start-Sleep -Milliseconds 80; [U]::mouse_event(16,0,0,0,0) }
function RClickName($n) { $e=FindByName $n 4; if ($e) { $r=$e.Current.BoundingRectangle; Write-Host "RC $n $([int]$r.X),$([int]$r.Y),$([int]$r.Width)"; RClick ([int]($r.X+$r.Width/2)) ([int]($r.Y+$r.Height/2)); return $true }; Write-Host "NO RC $n"; return $false }
ClickByName 'SQL Server' 8; Start-Sleep 6
ClickAny @('No thanks') 3; Start-Sleep 6
$srv = FindByName 'Server' 3; if ($srv) { try { $srv.SetFocus() } catch {} }
Keys 'localhost\SQLEXPRESS'; Start-Sleep 1; Keys '{TAB}'; Start-Sleep 1; Keys 'TidewellDB'; Start-Sleep 2
ClickAny @('OK') 5; Start-Sleep 12
ClickAny @('Connect') 5; Start-Sleep 12
ClickAny @('OK') 4; Start-Sleep 15
foreach ($t in @('Products','Sales','Sales2024')) { $it = FindByName $t 5; if ($it) { ClickEl $it; Start-Sleep 3; Keys ' '; Start-Sleep 5 } }
Away; Shot 'a0_nav'
ClickAny @('Transform Data','Transform data') 6; Start-Sleep 25
$pq = FindByName 'Untitled - Power Query Editor' 10
if ($pq) { try { $wp=$pq.GetCurrentPattern([System.Windows.Automation.WindowPattern]::Pattern); $wp.SetWindowVisualState([System.Windows.Automation.WindowVisualState]::Maximized) } catch {} }
Start-Sleep 3; Away; Shot 'a1_start'
# --- reference / duplicate
RClickName 'Sales' | Out-Null; Start-Sleep 3
Shot 'b1_query_menu'
ClickMenu 'Reference' | Out-Null; Start-Sleep 8
Away; Shot 'b2_referenced'
RClickName 'Sales' | Out-Null; Start-Sleep 3
ClickMenu 'Duplicate' | Out-Null; Start-Sleep 8
Away; Shot 'b3_duplicated'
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
# --- merge
ClickAny @('Sales') 4 | Out-Null; Start-Sleep 4
ClickAny @('Home') 3 | Out-Null; Start-Sleep 2
[U]::Click(1262,62); Start-Sleep 2
Away; Shot 'c1_merge_menu'
ClickMenu 'Merge Queries as New' | Out-Null; Start-Sleep 8
Away; Shot 'c2_merge_dialog'
[U]::Click(959,342); Start-Sleep 2
[U]::Click(756,496); Start-Sleep 2
Keys 'P'; Start-Sleep 1; Away; Shot 'c3_right_list'; Keys '{TAB}'; Start-Sleep 8
Away; Shot 'c4_right_products'
DumpNames 'names_merge2.txt'
ClickNamedAfter 'Product' 450 600 | Out-Null; Start-Sleep 4
Away; Shot 'c5_keys_selected'
Away; Shot 'c7_merge_ready'
ClickNamedAfter 'OK' 700 1100 | Out-Null; Start-Sleep 10
[U]::SetCursorPos(900,600); Start-Sleep 1
foreach ($k in 1..12) { [U]::mouse_event(0x1000,0,0,480,0); Start-Sleep -Milliseconds 150 }
Start-Sleep 2; Away; Shot 'c8_merged'
if (-not (HeaderIcon 'Products')) { [U]::Click(1620,192) }; Start-Sleep 3
Away; Shot 'c9_expand'
ClickNamedAfter '(Select All Columns)' 150 | Out-Null; Start-Sleep 1
ClickNamedAfter 'UnitCost' 150 | Out-Null; Start-Sleep 1
Away; Shot 'c10_expand_unitcost'
DumpNames 'names_expand.txt'
ClickNamedAfter 'OK' 150 1000 | Out-Null; Start-Sleep 8
Away; Shot 'c11_unitcost'
DumpNames 'names_merged.txt'
# --- append
ClickAny @('Sales') 4 | Out-Null; Start-Sleep 4
[U]::Click(1270,84); Start-Sleep 2
Away; Shot 'd1_append_menu'
ClickMenu 'Append Queries as New' | Out-Null; Start-Sleep 8
Away; Shot 'd2_append_dialog'
[U]::Click(756,583); Start-Sleep 2
Keys 'Sales2'; Start-Sleep 1; Away; Shot 'd3_second_list'; Keys '{TAB}'; Start-Sleep 3
Away; Shot 'd4_append_ready'
ClickNamedAfter 'OK' 600 1100 | Out-Null; Start-Sleep 10
Away; Shot 'd5_appended'
# --- enable load
RClickName 'Products' | Out-Null; Start-Sleep 3
Shot 'e1_load_menu'
ClickMenu 'Enable load' | Out-Null; Start-Sleep 4
Away; Shot 'e2_load_off'
DumpNames 'names_end.txt'

$rec.WaitForExit(5000) | Out-Null
Stop-Transcript
