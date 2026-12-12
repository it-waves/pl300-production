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
& $sqlcmd -S 'localhost\SQLEXPRESS' -E -d TidewellDB -Q "INSERT dbo.Sales (OrderID,OrderDate,Region,Category,Product,Customer,Units,UnitPrice,Revenue) SELECT OrderID+200000, DATEADD(year,-1,OrderDate), Region, Category, Product, Customer, Units, UnitPrice, Revenue FROM dbo.Sales WHERE OrderID % 7 <> 0 AND YEAR(OrderDate)=2025; SELECT YEAR(OrderDate) Y, COUNT(*) N, SUM(Revenue) R FROM dbo.Sales GROUP BY YEAR(OrderDate);" 2>&1 | Write-Host
& $sqlcmd -S 'localhost\SQLEXPRESS' -E -d TidewellDB -Q "ALTER TABLE dbo.Sales ADD ShipDate date; " 2>&1 | Write-Host
& $sqlcmd -S 'localhost\SQLEXPRESS' -E -d TidewellDB -Q "UPDATE dbo.Sales SET ShipDate = DATEADD(day, 1 + OrderID % 6, OrderDate);" 2>&1 | Write-Host

# ===== Power BI Desktop
StartDesktop
"version: $((Get-Item 'C:\Program Files\Microsoft Power BI Desktop\bin\PBIDesktop.exe').VersionInfo.ProductVersion)"
$rec = Rec 'l27_capture' 1800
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
# ===== L14: facts, dimensions, keys
function RClick($x,$y) { [U]::SetCursorPos($x,$y); Start-Sleep -Milliseconds 300; [U]::mouse_event(8,0,0,0,0); Start-Sleep -Milliseconds 80; [U]::mouse_event(16,0,0,0,0) }
function RClickName($n) { $e=FindByName $n 4; if ($e) { $r=$e.Current.BoundingRectangle; Write-Host "RC $n $([int]$r.X),$([int]$r.Y),$([int]$r.Width)"; RClick ([int]($r.X+$r.Width/2)) ([int]($r.Y+$r.Height/2)); return $true }; Write-Host "NO RC $n"; return $false }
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
function RHeader($name) { $c=FindByName $name 4; if ($c) { $r=$c.Current.BoundingRectangle; RClick ([int]($r.X+$r.Width/2)) ([int]($r.Y+$r.Height/2)); return $true }; Write-Host "NO RH $name"; return $false }
function LField($n) { $c = New-Object System.Windows.Automation.PropertyCondition([System.Windows.Automation.AutomationElement]::NameProperty, $n)
  foreach ($e in (Root).FindAll([System.Windows.Automation.TreeScope]::Descendants,$c)) { $r=$e.Current.BoundingRectangle; if ($r.Width -gt 0 -and $r.X -gt 1450) { Write-Host "LF $n $([int]$r.X),$([int]$r.Y) $($e.Current.ControlType.ProgrammaticName)"; [U]::Click([int]($r.X+$r.Width/2),[int]($r.Y+$r.Height/2)); return $true } }
  Write-Host "NO LF $n"; return $false }
function FindEnd($n,$ct,$minX=1440) { $c = New-Object System.Windows.Automation.PropertyCondition([System.Windows.Automation.AutomationElement]::ControlTypeProperty, $ct)
  $t0=Get-Date
  while (((Get-Date)-$t0).TotalSeconds -lt 6) {
   foreach ($e in (Root).FindAll([System.Windows.Automation.TreeScope]::Descendants,$c)) { $nm=$e.Current.Name.Trim(); $r=$e.Current.BoundingRectangle; if ($r.Width -gt 0 -and $r.X -ge $minX -and ($nm -eq $n -or $nm -like "* $n")) { Write-Host "FE '$($e.Current.Name)' $([int]$r.X),$([int]$r.Y),$([int]$r.Width)"; return $e } }
   Start-Sleep -Milliseconds 500 }
  Write-Host "NO FE $n"; return $null }
$TI=[System.Windows.Automation.ControlType]::TreeItem
$CBX=[System.Windows.Automation.ControlType]::CheckBox
$DI=[System.Windows.Automation.ControlType]::DataItem
function Fld($n) { $e=FindEnd $n $TI; if ($e) { $r=$e.Current.BoundingRectangle; [U]::Click([int]($r.X+60),[int]($r.Y+$r.Height/2)); return $true }; return $false }
function RFld($n) { $e=FindEnd $n $TI; if ($e) { $r=$e.Current.BoundingRectangle; RClick ([int]($r.X+70)) ([int]($r.Y+$r.Height/2)); return $true }; return $false }
function Chk($n) { $e=FindEnd $n $CBX; if ($e) { ClickEl $e; return $true }; return $false }
function ColHdr($n) { $e=FindEnd "$n with filter button" $DI 0; if (-not $e) { $c=New-Object System.Windows.Automation.PropertyCondition([System.Windows.Automation.AutomationElement]::NameProperty,"$n with filter button"); $e=(Root).FindFirst([System.Windows.Automation.TreeScope]::Descendants,$c) }
  if ($e) { $r=$e.Current.BoundingRectangle; Write-Host "COL $n $([int]$r.X),$([int]$r.Y)"; [U]::Click([int]($r.X+18),[int]($r.Y+$r.Height/2)); return $true }; Write-Host "NO COL $n"; return $false }
function Ribbon($tag) { $cc = New-Object System.Windows.Automation.PropertyCondition([System.Windows.Automation.AutomationElement]::IsEnabledProperty, $true)
  foreach ($e in (Root).FindAll([System.Windows.Automation.TreeScope]::Descendants,$cc)) { $r=$e.Current.BoundingRectangle; if ($r.Width -gt 0 -and $r.Y -ge 66 -and $r.Y -lt 160 -and $e.Current.Name) { Write-Host ("RB[$tag] {0} '{1}' {2},{3},{4}" -f $e.Current.ControlType.ProgrammaticName,$e.Current.Name,[int]$r.X,[int]$r.Y,[int]$r.Width) } } }
# ===== L19: measures, quick measures, column vs measure vs table
function Drag($x1,$y1,$x2,$y2) { [U]::SetCursorPos($x1,$y1); Start-Sleep -Milliseconds 300; [U]::mouse_event(2,0,0,0,0); Start-Sleep -Milliseconds 300
  foreach ($k in 1..20) { [U]::SetCursorPos([int]($x1+($x2-$x1)*$k/20),[int]($y1+($y2-$y1)*$k/20)); Start-Sleep -Milliseconds 40 }; Start-Sleep -Milliseconds 400; [U]::mouse_event(4,0,0,0,0) }
function Ctr($e) { $r=$e.Current.BoundingRectangle; return @([int]($r.X+$r.Width/2),[int]($r.Y+$r.Height/2)) }
function AtPoint($x,$y) { $res=@(); $c=[System.Windows.Automation.Condition]::TrueCondition
  foreach ($e in (Root).FindAll([System.Windows.Automation.TreeScope]::Descendants,$c)) { $r=$e.Current.BoundingRectangle; if ($r.Width -gt 0 -and $r.Width -lt 300 -and $r.X -le $x -and ($r.X+$r.Width) -ge $x -and $r.Y -le $y -and ($r.Y+$r.Height) -ge $y) { $res+=$e } }; return $res }
function SetDec($n) { Away; Start-Sleep 2
  foreach ($e in (AtPoint 257 121)) { $r=$e.Current.BoundingRectangle; Write-Host ("CUR {0} '{1}' {2},{3},{4}" -f $e.Current.ControlType.ProgrammaticName,$e.Current.Name,[int]$r.X,[int]$r.Y,[int]$r.Width); try { $e.GetCurrentPattern([System.Windows.Automation.InvokePattern]::Pattern).Invoke(); Write-Host 'CUR INVOKED'; break } catch {} }
  Start-Sleep 3
  foreach ($e in (AtPoint 385 121)) { $r=$e.Current.BoundingRectangle; Write-Host ("DEC {0} '{1}' {2},{3},{4}" -f $e.Current.ControlType.ProgrammaticName,$e.Current.Name,[int]$r.X,[int]$r.Y,[int]$r.Width); try { $e.GetCurrentPattern([System.Windows.Automation.ValuePattern]::Pattern).SetValue("$n"); Write-Host 'DEC SET'; try { $e.SetFocus() } catch {}; Start-Sleep 1; Keys '{ENTER}'; Start-Sleep 1; Keys '{TAB}'; break } catch {} }
  Start-Sleep 3; Away; Shot 'dec_dbg' }

function TreeAll($tag) { DumpNames "n_$tag.txt" }
# ===== L27: faster models
ClickAny @('No thanks') 4 | Out-Null; Start-Sleep 3
ClickByName 'SQL Server' 8; Start-Sleep 6
ClickAny @('No thanks') 3; Start-Sleep 6
$srv = FindByName 'Server' 3; if ($srv) { try { $srv.SetFocus() } catch {} }
Keys 'localhost\SQLEXPRESS'; Start-Sleep 1; Keys '{TAB}'; Start-Sleep 1; Keys 'TidewellDB'; Start-Sleep 2
ClickAny @('OK') 5; Start-Sleep 12
ClickAny @('Connect') 5; Start-Sleep 12
ClickAny @('OK') 4; Start-Sleep 15
$it = FindByName 'Sales' 5; if ($it) { ClickEl $it; Start-Sleep 3; Keys ' '; Start-Sleep 5 }
ClickAny @('Transform Data','Transform data') 6; Start-Sleep 25
$pq = FindByName 'Untitled - Power Query Editor' 10
if ($pq) { try { $wp=$pq.GetCurrentPattern([System.Windows.Automation.WindowPattern]::Pattern); $wp.SetWindowVisualState([System.Windows.Automation.WindowVisualState]::Maximized) } catch {} }
Start-Sleep 3; Away; Shot 'p1_sales'
DumpNames 'n_p1.txt'
# --- 1. remove an unneeded column (Customer: high cardinality, not used by the report)
Header 'Customer'; Start-Sleep 2
Away; Shot 'p2_customer_sel'
ClickAny @('Home') 3 | Out-Null; Start-Sleep 2
$rc=FindByName 'Remove Columns' 3; if ($rc) { $r=$rc.Current.BoundingRectangle; Write-Host "RCOL $([int]$r.X),$([int]$r.Y),$([int]$r.Width),$([int]$r.Height)"; [U]::Click([int]($r.X+$r.Width/2),[int]($r.Y+$r.Height/3)) } else { Write-Host 'NO RCOL' }
Start-Sleep 3; Away; Shot 'p3_rcol_menu'
ClickMenu 'Remove Columns' | Out-Null; Start-Sleep 7
Away; Shot 'p4_removed'
# --- 2. remove unneeded rows: keep only 2025
HeaderIcon 'OrderDate' | Out-Null; Start-Sleep 3
Away; Shot 'p5_filter_menu'
DumpNames 'n_p5.txt'
ClickMenu 'Date Filters' $true | Out-Null; Start-Sleep 2
Away; Shot 'p6_date_filters'
DumpNames 'n_p6.txt'
ClickMenu 'After...' | Out-Null; Start-Sleep 5
Away; Shot 'p7_filter_dialog'
DumpNames 'n_p7.txt'
$cbs=@(); $cc=New-Object System.Windows.Automation.PropertyCondition([System.Windows.Automation.AutomationElement]::ControlTypeProperty,[System.Windows.Automation.ControlType]::ComboBox)
foreach ($e in (Root).FindAll([System.Windows.Automation.TreeScope]::Descendants,$cc)) { $r=$e.Current.BoundingRectangle; if ($r.Width -gt 0) { Write-Host ("CB '{0}' {1},{2},{3}" -f $e.Current.Name,[int]$r.X,[int]$r.Y,[int]$r.Width); $cbs+=$e } }
$ed=$null; $ce=New-Object System.Windows.Automation.PropertyCondition([System.Windows.Automation.AutomationElement]::ControlTypeProperty,[System.Windows.Automation.ControlType]::Edit)
foreach ($e in (Root).FindAll([System.Windows.Automation.TreeScope]::Descendants,$ce)) { $r=$e.Current.BoundingRectangle; if ($r.Width -gt 0 -and $r.Y -gt 300 -and $r.Y -lt 700 -and $r.X -gt 500) { Write-Host ("ED '{0}' {1},{2},{3}" -f $e.Current.Name,[int]$r.X,[int]$r.Y,[int]$r.Width); if (-not $ed) { $ed=$e } } }
if ($ed) { ClickEl $ed; Start-Sleep 1; Keys '^a'; Keys '12/31/2024'; Start-Sleep 2 } else { Write-Host 'NO VALUE EDIT' }
Away; Shot 'p8_filter_filled'
ClickNamedAfter 'OK' 400 700 | Out-Null; Start-Sleep 8
Away; Shot 'p9_filtered'
DumpNames 'n_p9.txt'
# --- 3. reduce granularity: monthly summary on a reference query
RClickName 'Sales' | Out-Null; Start-Sleep 3
ClickMenu 'Reference' | Out-Null; Start-Sleep 8
RClickName 'Sales (2)' | Out-Null; Start-Sleep 3
ClickMenu 'Rename' | Out-Null; Start-Sleep 2
Keys '^a'; Keys 'SalesMonthly'; Keys '{ENTER}'; Start-Sleep 4
Header 'OrderDate'; Start-Sleep 2
ClickAny @('Transform') 3 | Out-Null; Start-Sleep 2
$dt=FindByName 'Date' 3; if ($dt) { $r=$dt.Current.BoundingRectangle; Write-Host "DT $([int]$r.X),$([int]$r.Y),$([int]$r.Width),$([int]$r.Height)"; [U]::Click([int]($r.X+$r.Width/2),[int]($r.Y+$r.Height/2)) }; Start-Sleep 2
Away; Shot 'g1_date_menu'
ClickMenu 'Month' $true | Out-Null; Start-Sleep 2
ClickMenu 'Start of Month' | Out-Null; Start-Sleep 6
Away; Shot 'g2_start_of_month'
Header 'OrderDate'; Start-Sleep 1
Add-Type 'using System;using System.Runtime.InteropServices;public class KB{[DllImport("user32.dll")] public static extern void keybd_event(byte k,byte s,int f,int e);}'
$cat=FindByName 'Category' 3
if ($cat) { $r=$cat.Current.BoundingRectangle; [KB]::keybd_event(0x11,0,0,0); Start-Sleep -Milliseconds 200; [U]::Click([int]($r.X+$r.Width/2),[int]($r.Y+$r.Height/2)); Start-Sleep -Milliseconds 200; [KB]::keybd_event(0x11,0,2,0) } else { Write-Host 'NO CAT HDR' }
Start-Sleep 2; Away; Shot 'g3_two_cols'
ClickAny @('Transform') 3 | Out-Null; Start-Sleep 2
ClickAny @('Group By') 4 | Out-Null; Start-Sleep 6
Away; Shot 'g4_group_dialog'
DumpNames 'n_g4.txt'
$done=$false; foreach ($e in (Root).FindAll([System.Windows.Automation.TreeScope]::Descendants,(New-Object System.Windows.Automation.PropertyCondition([System.Windows.Automation.AutomationElement]::ControlTypeProperty,[System.Windows.Automation.ControlType]::Edit)))) {
  $v=''; try { $v=$e.GetCurrentPattern([System.Windows.Automation.ValuePattern]::Pattern).Current.Value } catch {}
  $r=$e.Current.BoundingRectangle; if ($r.Width -gt 0) { Write-Host ("GE '{0}' v='{1}' {2},{3},{4}" -f $e.Current.Name,$v,[int]$r.X,[int]$r.Y,[int]$r.Width) }
  if (-not $done -and $v -eq 'Count') { ClickEl $e; Start-Sleep 1; Keys '^a'; Keys 'Revenue'; Start-Sleep 1; $done=$true; $aggY=[int]($r.Y+$r.Height/2) } }
$cbl=@(); foreach ($e in (Root).FindAll([System.Windows.Automation.TreeScope]::Descendants,(New-Object System.Windows.Automation.PropertyCondition([System.Windows.Automation.AutomationElement]::ControlTypeProperty,[System.Windows.Automation.ControlType]::ComboBox)))) { $r=$e.Current.BoundingRectangle; if ($r.Width -gt 0) { Write-Host ("GC '{0}' {1},{2},{3}" -f $e.Current.Name,[int]$r.X,[int]$r.Y,[int]$r.Width); if ($aggY -and [math]::Abs(($r.Y+$r.Height/2)-$aggY) -lt 12) { $cbl+=$e } } }
$cbl = $cbl | Sort-Object { $_.Current.BoundingRectangle.X }
Write-Host "AGG COMBOS $($cbl.Count)"
if ($cbl.Count -ge 1) { ClickEl $cbl[0]; Start-Sleep 2; ClickLI 'Sum' | Out-Null; Start-Sleep 2 }
Away; Shot 'g5_sum'
$cbl=@(); foreach ($e in (Root).FindAll([System.Windows.Automation.TreeScope]::Descendants,(New-Object System.Windows.Automation.PropertyCondition([System.Windows.Automation.AutomationElement]::ControlTypeProperty,[System.Windows.Automation.ControlType]::ComboBox)))) { $r=$e.Current.BoundingRectangle; if ($r.Width -gt 0 -and $aggY -and [math]::Abs(($r.Y+$r.Height/2)-$aggY) -lt 12) { $cbl+=$e } }
$cbl = $cbl | Sort-Object { $_.Current.BoundingRectangle.X }
if ($cbl.Count -ge 2) { ClickEl $cbl[1]; Start-Sleep 2; ClickLI 'Revenue' | Out-Null; Start-Sleep 2 }
Away; Shot 'g6_group_filled'
ClickNamedAfter 'OK' 400 900 | Out-Null; Start-Sleep 8
Away; Shot 'g7_grouped'
DumpNames 'n_g7.txt'
# --- close & apply
ClickAny @('Home') 3 | Out-Null; Start-Sleep 2
ClickAny @('Close & Apply','Close &Apply') 6; Start-Sleep 40
Away; Shot 'r0_loaded'
# --- two visuals for Performance Analyzer
LField 'Sales' | Out-Null; Start-Sleep 3
[U]::Click(700,600); Start-Sleep 2
Chk 'Category' | Out-Null; Start-Sleep 6
Chk 'Revenue' | Out-Null; Start-Sleep 6
[U]::Click(1200,900); Start-Sleep 2
Chk 'Region' | Out-Null; Start-Sleep 6
Chk 'Units' | Out-Null; Start-Sleep 6
Away; Shot 'r1_visuals'
DumpNames 'n_r1.txt'
# --- Performance Analyzer
ClickAny @('Optimize') 4 | Out-Null; Start-Sleep 3
Ribbon 'opt'
ClickAny @('Performance analyzer','Performance Analyzer') 4 | Out-Null; Start-Sleep 5
Away; Shot 'a1_pa_pane'
ClickAny @('Start recording') 4 | Out-Null; Start-Sleep 3
ClickAny @('Refresh visuals') 4 | Out-Null; Start-Sleep 10
Away; Shot 'a2_refreshed'
DumpNames 'n_a2.txt'
$tb=$null; $c=New-Object System.Windows.Automation.PropertyCondition([System.Windows.Automation.AutomationElement]::ControlTypeProperty,[System.Windows.Automation.ControlType]::TreeItem)
foreach ($e in (Root).FindAll([System.Windows.Automation.TreeScope]::Descendants,$c)) { $r=$e.Current.BoundingRectangle; if ($r.Width -gt 0) { Write-Host ("PT '{0}' {1},{2},{3}" -f $e.Current.Name,[int]$r.X,[int]$r.Y,[int]$r.Width) } }
if (-not (ClickAny @('Table') 3)) { Write-Host 'NO TABLE ENTRY' }
Start-Sleep 4; Away; Shot 'a3_expanded'
DumpNames 'n_a3.txt'
ClickAny @('Run in DAX query view') 4 | Out-Null; Start-Sleep 12
Away; Shot 'q1_from_pa'
DumpNames 'n_q1.txt'
ClickAny @('Run') 4 | Out-Null; Start-Sleep 10
Away; Shot 'q2_ran'
# --- own DAX query
[U]::Click(700,400); Start-Sleep 1; Keys '^a'; Start-Sleep 1
Keys (Lit 'EVALUATE'); Keys '+{ENTER}'; Keys (Lit 'SUMMARIZECOLUMNS(Sales[Region], "Revenue", SUM(Sales[Revenue]), "Orders", COUNTROWS(Sales))'); Start-Sleep 3
Away; Shot 'q3_typed'
ClickAny @('Run') 4 | Out-Null; Start-Sleep 10
Away; Shot 'q4_result'
DumpNames 'n_q4.txt'

$rec.WaitForExit(5000) | Out-Null
Stop-Transcript
