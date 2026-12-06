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
$rec = Rec 'l07_capture' 600
Start-Sleep 2
[U]::Click(328, 186); Start-Sleep 30
[U]::Click(640, 33); Start-Sleep 2
Away; Shot 'a_blank'

# --- helpers from L03
$FieldRow=@{Category=0;Customer=1;OrderDate=2;OrderID=3;Product=4;Region=5;Revenue=6;UnitPrice=7;Units=8}
function Tick($field) { $y = 274 + 24*$FieldRow[$field]; Write-Host "tick $field at 1791,$y"; [U]::SetCursorPos(1791,$y); Start-Sleep 1; [U]::Click(1791, $y) }

# ===== SQL Server in DirectQuery mode
ClickByName 'SQL Server' 8; Start-Sleep 6
ClickAny @('No thanks') 3; Start-Sleep 6
$srv = FindByName 'Server' 3; if ($srv) { try { $srv.SetFocus() } catch {} }
Keys 'localhost\SQLEXPRESS'; Start-Sleep 1; Keys '{TAB}'; Start-Sleep 1; Keys 'TidewellDB'; Start-Sleep 2
$dq = FindByName 'DirectQuery' 3; if ($dq) { $r=$dq.Current.BoundingRectangle; [U]::Click([int]($r.X+$r.Width/2),[int]($r.Y+$r.Height/2)) }
Start-Sleep 2; Away; Shot 'b1_dq_selected'
ClickAny @('OK') 5; Start-Sleep 12
ClickAny @('Connect') 5; Start-Sleep 12
ClickAny @('OK') 4; Start-Sleep 15
[U]::Click(632, 357); Start-Sleep 3; Keys ' '; Start-Sleep 6
Away; Shot 'c1_nav_sales'
ClickByName 'Load' 6; Start-Sleep 20
Away; Shot 'c2_after_load'
DumpNames 'names_after_load.txt'
ClickAny @('Connection settings','OK') 3; Start-Sleep 10
Away; Shot 'c3_loaded'
DumpNames 'names_loaded.txt'

# expand table, card of Revenue
ClickAny @('Sales') 5; Start-Sleep 4
Tick 'Revenue'; Start-Sleep 10
ClickByName 'Card' 5; Start-Sleep 8
Away; Shot 'd1_card'
DumpNames 'names_card.txt'

# ===== Performance analyzer
ClickByName 'Optimize' 5; Start-Sleep 3
Shot 'e0_optimize'
ClickAny @('Performance analyzer') 5; Start-Sleep 5
ClickAny @('Start recording') 5; Start-Sleep 3
ClickAny @('Refresh visuals') 5; Start-Sleep 10
Away; Shot 'e1_perf'
DumpNames 'names_perf.txt'
[U]::SetCursorPos(1163,327); Start-Sleep 1; [U]::Click(1163,327); Start-Sleep 2
Away; Shot 'e2_perf_expand'
DumpNames 'names_perf2.txt'

# ===== Model view: table properties, storage mode
ClickByName 'Model view' 5; Start-Sleep 8
[U]::SetCursorPos(170,257); Start-Sleep 1; [U]::Click(170,257); Start-Sleep 3
Away; Shot 'g1_model_sales'
DumpNames 'names_model2.txt'
ClickAny @('Advanced') 3; Start-Sleep 2
Away; Shot 'g2_advanced'
DumpNames 'names_model3.txt'
[U]::SetCursorPos(1499,703); Start-Sleep 1; [U]::Click(1499,703); Start-Sleep 2; Shot 'g3_storage_dropdown'; DumpNames 'names_dropdown.txt'; Keys '{ESC}'; Start-Sleep 1

# ===== Status bar switch DirectQuery -> Import
ClickByName 'Storage Mode: DirectQuery (click to change)' 5; Start-Sleep 4
Away; Shot 'h1_switch_dialog'
DumpNames 'names_switch.txt'
[U]::SetCursorPos(1125,603); Start-Sleep 1; [U]::Click(1125,603); Start-Sleep 5; Shot 'h1b_loading'; Start-Sleep 30
Away; Shot 'h2_after_switch'
DumpNames 'names_after_switch.txt'
ClickAny @('Table view') 5; Start-Sleep 6
Away; Shot 'h3_table_view'
ClickByName 'Model view' 5; Start-Sleep 6
[U]::SetCursorPos(170,257); Start-Sleep 1; [U]::Click(170,257); Start-Sleep 3
ClickAny @('Advanced') 3; Start-Sleep 2
Away; Shot 'h4_model_import'
DumpNames 'names_model_import.txt'
[U]::SetCursorPos(1499,703); Start-Sleep 1; [U]::Click(1499,703); Start-Sleep 2; Shot 'h5_import_dropdown'; DumpNames 'names_import_dropdown.txt'; Keys '{ESC}'

$rec.WaitForExit(5000) | Out-Null
Stop-Transcript
