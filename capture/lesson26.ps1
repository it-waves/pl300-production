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
$rec = Rec 'l26_capture' 1800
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
# ===== L16: relationships
ClickAny @('No thanks') 4 | Out-Null; Start-Sleep 3
ClickByName 'SQL Server' 8; Start-Sleep 6
ClickAny @('No thanks') 3; Start-Sleep 6
$srv = FindByName 'Server' 3; if ($srv) { try { $srv.SetFocus() } catch {} }
Keys 'localhost\SQLEXPRESS'; Start-Sleep 1; Keys '{TAB}'; Start-Sleep 1; Keys 'TidewellDB'; Start-Sleep 2
ClickAny @('OK') 5; Start-Sleep 12
ClickAny @('Connect') 5; Start-Sleep 12
ClickAny @('OK') 4; Start-Sleep 15
foreach ($t in @('Products','Sales')) { $it = FindByName $t 5; if ($it) { ClickEl $it; Start-Sleep 3; Keys ' '; Start-Sleep 5 } }
ClickAny @('Load') 6 | Out-Null; Start-Sleep 50
Away; Shot 'a1_loaded'
ClickAny @('Model view') 5 | Out-Null; Start-Sleep 10
Away; Shot 'b1_model_auto'
# --- L17: full date table
ClickAny @('New table') 5 | Out-Null; Start-Sleep 6
[U]::Click(700,178); Start-Sleep 1; Keys '^a'; Start-Sleep 1
Keys (Lit 'DimDate = ADDCOLUMNS(CALENDAR(DATE(2024,1,1), DATE(2025,12,31)), "Year", YEAR([Date]), "Month", FORMAT([Date], "MMM"), "MonthNo", MONTH([Date]))'); Start-Sleep 2
Away; Shot 'c1_dax_table'
Keys '{ENTER}'; Start-Sleep 12
ClickAny @('Table view') 5 | Out-Null; Start-Sleep 8
[U]::Click(1770,250); Start-Sleep 6
Away; Shot 'c2_dimdate_table'
DumpNames 'names_tableview.txt'
ClickAny @('Mark as date table') 5 | Out-Null; Start-Sleep 6
Away; Shot 'c3_mark_dialog'
[U]::Click(600,382); Start-Sleep 3
Away; Shot 'c3b_mark_on'
DumpNames 'names_mark_on.txt'
$cc = New-Object System.Windows.Automation.PropertyCondition([System.Windows.Automation.AutomationElement]::ControlTypeProperty, [System.Windows.Automation.ControlType]::ComboBox)
$done=$false
foreach ($e in (Root).FindAll([System.Windows.Automation.TreeScope]::Descendants,$cc)) { $r=$e.Current.BoundingRectangle; if (-not $done -and $r.Y -gt 380 -and $r.Y -lt 760 -and $r.X -gt 540 -and $r.X -lt 1380) { Write-Host "COMBO '$($e.Current.Name)' $([int]$r.X),$([int]$r.Y),$([int]$r.Width)"; [U]::Click([int]($r.X+$r.Width/2),[int]($r.Y+$r.Height/2)); $done=$true } }
Start-Sleep 2; Away; Shot 'c3c_mark_list'
if (-not (ClickLI 'Date')) { Keys 'Date'; Start-Sleep 1; Keys '{ENTER}' }; Start-Sleep 5
Away; Shot 'c3d_mark_valid'
[U]::Click(1237,821); Start-Sleep 6
Away; Shot 'c3e_marked'

ClickAny @('Model view') 5 | Out-Null; Start-Sleep 8
ClickAny @('Manage relationships') 5 | Out-Null; Start-Sleep 6
function NewRel($fromCol,$toCol,$tag,$fromTbl='Sales') {
  ClickAny @('New relationship','New relationship...') 5 | Out-Null; Start-Sleep 6
  [U]::Click(800,270); Start-Sleep 2; Away; Shot "${tag}_from_list"
  if (-not (ClickLI $fromTbl)) { Keys $fromTbl; Start-Sleep 1; Keys '{ENTER}' }; Start-Sleep 5
  if ($fromCol -eq 'ShipDate') { [U]::SetCursorPos(950,350); Start-Sleep 1; foreach ($k in 1..10) { [U]::mouse_event(0x1000,0,0,240,0); Start-Sleep -Milliseconds 150 }; Start-Sleep 1 }
  if ($fromCol -eq 'ShipDate') { [U]::Click(1010,308) } else { ClickNamedAfter $fromCol 290 600 | Out-Null }; Start-Sleep 2
  [U]::Click(800,455); Start-Sleep 2
  if (-not (ClickLI 'DimDate')) { Keys 'DimDate'; Start-Sleep 1; Keys '{ENTER}' }; Start-Sleep 5
  ClickNamedAfter $toCol 480 600 | Out-Null; Start-Sleep 3
  Away; Shot "${tag}_filled"
}

NewRel 'OrderDate' 'Date' 'd3'
[U]::Click(1164,863); Start-Sleep 6
Away; Shot 'd5_rels'
DumpNames 'n_rels.txt'
[U]::Click(1329,852); Start-Sleep 4
Away; Shot 'e1_model'
# ===== L18: table and column properties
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
function NewM($f,$fmt,$tag) {
  ClickAny @('New measure') 5 | Out-Null; Start-Sleep 6
  [U]::Click(700,178); Start-Sleep 1; Keys '^a'; Start-Sleep 1
  Keys (Lit $f); Start-Sleep 2; Away; Shot "${tag}_typed"
  Keys '{ENTER}'; Start-Sleep 8
  SelectCombo 'Home table' 'Sales' | Out-Null; Start-Sleep 3
  if ($fmt) { SelectCombo 'Format' $fmt | Out-Null; Start-Sleep 3 }
  if ($fmt -eq 'Currency') { SetDec 2 }
  Away; Shot "${tag}_done" }
# sort months first
ClickAny @('Table view') 5 | Out-Null; Start-Sleep 8
Fld 'DimDate' | Out-Null; Start-Sleep 5
ColHdr 'Month' | Out-Null; Start-Sleep 4
ClickAny @('Sort by column') 5 | Out-Null; Start-Sleep 3
ClickNamedAfter 'MonthNo' 150 300 | Out-Null; Start-Sleep 6
ClickAny @('Report view') 5 | Out-Null; Start-Sleep 8
LField 'DimDate' | Out-Null; Start-Sleep 3
Chk 'Month' | Out-Null; Start-Sleep 8
[U]::Click(700,700); Start-Sleep 2
foreach ($k in 1..8) { ClickByName 'Zoom In' 3 | Out-Null; Start-Sleep -Milliseconds 700 }
[U]::SetCursorPos(600,500); foreach ($k in 1..15) { [U]::mouse_event(0x0800,0,0,240,0); Start-Sleep -Milliseconds 120 }
foreach ($k in 1..15) { [U]::mouse_event(0x1000,0,0,-240,0); Start-Sleep -Milliseconds 120 }
Start-Sleep 2
[U]::Click(250,240); Start-Sleep 3
$hd=FindByName 'Visual container header' 3
$vb=FindByName 'Visual action buttons' 3
if ($hd -and $vb) { $r=$hd.Current.BoundingRectangle; $q=$vb.Current.BoundingRectangle; $ex=[int]($r.X+$r.Width+3); $my=[int](($q.Y+$r.Y+$r.Height)/2); Write-Host "EDGE $ex,$my"; Drag $ex $my 980 $my; Start-Sleep 3 } else { Write-Host 'NO VISUAL BOUNDS' }
Away; Shot 'a1b_widened'
LField 'Sales' | Out-Null; Start-Sleep 3
Away; Shot 'a2_report_month'

# ===== L26: calculation groups


function NewML($lines,$fmt,$tag) {
  ClickAny @('New measure') 5 | Out-Null; Start-Sleep 6
  [U]::Click(700,178); Start-Sleep 1; Keys '^a'; Start-Sleep 1
  $first=$true; foreach ($ln in $lines) { if (-not $first) { Keys '+{ENTER}'; Start-Sleep -Milliseconds 400 }; Keys (Lit $ln); Start-Sleep -Milliseconds 600; $first=$false }
  Start-Sleep 2; Away; Shot "${tag}_typed"
  Keys '{ENTER}'; Start-Sleep 8
  SelectCombo 'Home table' 'Sales' | Out-Null; Start-Sleep 3
  if ($fmt) { SelectCombo 'Format' $fmt | Out-Null; Start-Sleep 3 }
  if ($fmt -eq 'Currency') { SetDec 2 }
  Away; Shot "${tag}_done" }


function SlItem($n) { [U]::SetCursorPos(600,500); foreach ($k in 1..20) { [U]::mouse_event(0x0800,0,0,-240,0); Start-Sleep -Milliseconds 100 }; Start-Sleep 2; $c=New-Object System.Windows.Automation.PropertyCondition([System.Windows.Automation.AutomationElement]::ControlTypeProperty,$CBX)
  foreach ($e in (Root).FindAll([System.Windows.Automation.TreeScope]::Descendants,$c)) { $r=$e.Current.BoundingRectangle; if ($r.Width -gt 0 -and $r.X -lt 1350 -and $e.Current.Name.Trim() -eq $n) { Write-Host "SL $n $([int]$r.X),$([int]$r.Y)"; ClickEl $e; return $true } }
  Write-Host "NO SL $n"; return $false }
function NewItem($f,$n,$tag) {
  if (RFld "Calculation items ($n)") { Start-Sleep 2; Away; Shot "${tag}_menu"; ClickMenu 'New calculation item' | Out-Null } else { Write-Host 'NO ITEMS NODE' }
  Start-Sleep 6; [U]::Click(700,178); Start-Sleep 1; Keys '^a'; Start-Sleep 1
  Keys (Lit $f); Start-Sleep 2; Away; Shot "${tag}_typed"
  Keys '{ENTER}'; Start-Sleep 8; Away; Shot "${tag}_done" }
function PropName($new) { $c=New-Object System.Windows.Automation.PropertyCondition([System.Windows.Automation.AutomationElement]::ControlTypeProperty,[System.Windows.Automation.ControlType]::Edit)
  foreach ($e in (Root).FindAll([System.Windows.Automation.TreeScope]::Descendants,$c)) { $r=$e.Current.BoundingRectangle; if ($r.Width -gt 0 -and $r.X -gt 1340 -and $r.X -lt 1640 -and $r.Y -gt 240 -and $r.Y -lt 320) { Write-Host ("PN '{0}' {1},{2}" -f $e.Current.Name,[int]$r.X,[int]$r.Y); ClickEl $e; Start-Sleep 1; Keys '^a'; Start-Sleep 1; Keys (Lit $new); Start-Sleep 1; Keys '{ENTER}'; Start-Sleep 4; return $true } }
  Write-Host "NO PN $new"; return $false }
Fld 'Sales' | Out-Null; Start-Sleep 3
NewM 'Total Revenue = SUM(Sales[Revenue])' 'Currency' 'm1'
NewM 'Total Units = SUM(Sales[Units])' $null 'm2'
# year slicer = 2025 (proven L24 flow)
[U]::Click(1000,800); Start-Sleep 3
ClickLI 'Slicer' | Out-Null; Start-Sleep 5
Chk 'Year' | Out-Null; Start-Sleep 8
$sl=$null; $cs=New-Object System.Windows.Automation.PropertyCondition([System.Windows.Automation.AutomationElement]::ControlTypeProperty,[System.Windows.Automation.ControlType]::Slider)
foreach ($e in (Root).FindAll([System.Windows.Automation.TreeScope]::Descendants,$cs)) { if (-not $sl -and $e.Current.Name -eq 'Year') { $sl=$e } }
if ($sl) { $r=$sl.Current.BoundingRectangle; $bx=[int]($r.X+40); $by=[int]($r.Y-28); Write-Host "YEARBOX $bx,$by"; [U]::Click($bx,$by); Start-Sleep 1; Keys '^a'; Start-Sleep 1; Keys '2025'; Start-Sleep 1; Keys '{ENTER}' } else { Write-Host 'NO YEAR SLIDER' }
Start-Sleep 6
[U]::SetCursorPos(600,500); foreach ($k in 1..20) { [U]::mouse_event(0x0800,0,0,240,0); Start-Sleep -Milliseconds 120 }
Start-Sleep 2
[U]::Click(250,240); Start-Sleep 3
Chk 'Total Revenue' | Out-Null; Start-Sleep 6
Chk 'Total Units' | Out-Null; Start-Sleep 6
Away; Shot 'r1_plain'
DumpNames 'n_r1.txt'
# ===== calculation group
ClickAny @('Model view') 5 | Out-Null; Start-Sleep 10
ClickAny @('Calculation group') 5 | Out-Null; Start-Sleep 6
Away; Shot 'g1_prompt'
ClickAny @('Yes') 4 | Out-Null; Start-Sleep 10
Away; Shot 'g2_created'
[U]::Click(700,178); Start-Sleep 1; Keys '^a'; Start-Sleep 1
Keys (Lit 'Current = SELECTEDMEASURE()'); Start-Sleep 2; Away; Shot 'g3_typed'
Keys '{ENTER}'; Start-Sleep 8; Away; Shot 'g3_done'
NewItem 'YTD = CALCULATE(SELECTEDMEASURE(), DATESYTD(DimDate[Date]))' 1 'g4'
NewItem 'PY = CALCULATE(SELECTEDMEASURE(), SAMEPERIODLASTYEAR(DimDate[Date]))' 2 'g5'
DumpNames 'n_g5.txt'
Fld 'Calculation group column' | Out-Null; Start-Sleep 4
PropName 'Time View' | Out-Null
Fld 'Calculation group' | Out-Null; Start-Sleep 4
PropName 'Time Calc' | Out-Null
Start-Sleep 3; Away; Shot 'g6_items'
DumpNames 'n_g6.txt'
ClickAny @('Report view') 5 | Out-Null; Start-Sleep 8
[U]::Click(1200,900); Start-Sleep 2
ClickLI 'Slicer' | Out-Null; Start-Sleep 5
LField 'Time Calc' | Out-Null; Start-Sleep 3
if (-not (Chk 'Time View')) { Chk 'Calculation group column' | Out-Null }; Start-Sleep 8
Away; Shot 'r0_slicers'
DumpNames 'n_r0.txt'
function Focus($tag) { [U]::SetCursorPos(600,500); foreach ($k in 1..20) { [U]::mouse_event(0x0800,0,0,240,0); Start-Sleep -Milliseconds 100 }; Start-Sleep 2; [U]::Click(250,240); Start-Sleep 3; if (-not (ClickAny @('Focus mode') 4)) { Write-Host 'NO FOCUS' }; Start-Sleep 5; Away; Shot $tag; DumpNames "n_$tag.txt"; if (-not (ClickAny @('Back to report') 4)) { Keys '{ESC}' }; Start-Sleep 5 }
Focus 'f0_plain'
SlItem 'YTD' | Out-Null; Start-Sleep 6
Away; Shot 'r2_ytd'
Focus 'f1_ytd'
SlItem 'PY' | Out-Null; Start-Sleep 6
Away; Shot 'r3_py'
Focus 'f2_py'
SlItem 'Current' | Out-Null; Start-Sleep 6
Focus 'f3_current'

$rec.WaitForExit(5000) | Out-Null
Stop-Transcript
