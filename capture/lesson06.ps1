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
$rec = Rec 'l06_capture' 600
Start-Sleep 2
[U]::Click(328, 186); Start-Sleep 30
[U]::Click(640, 33); Start-Sleep 2
Away; Shot 'a_blank'

ClickByName 'SQL Server' 8; Start-Sleep 6
Shot 'b1_after_sql_click'
ClickAny @('No thanks') 3; Start-Sleep 6
Away; Shot 'b2_sql_dialog'
DumpNames 'names_sql_dialog.txt'
$srv = FindByName 'Server' 3; if ($srv) { try { $srv.SetFocus() } catch {} }
Keys 'localhost\SQLEXPRESS'; Start-Sleep 1; Keys '{TAB}'; Start-Sleep 1; Keys 'TidewellDB'; Start-Sleep 2
Shot 'b3_sql_typed'
ClickAny @('Advanced options') 3; Start-Sleep 3
Away; Shot 'b4_advanced'
ClickAny @('OK') 5; Start-Sleep 12
Away; Shot 'c1_after_ok'
DumpNames 'names_after_ok.txt'
ClickAny @('Connect') 5; Start-Sleep 12
Away; Shot 'c2_after_connect'
DumpNames 'names_after_connect.txt'
ClickAny @('OK') 4; Start-Sleep 15
Away; Shot 'c3_navigator'
DumpNames 'names_nav.txt'
[U]::Click(640, 332); Start-Sleep 3; Keys ' '; Start-Sleep 5
Away; Shot 'c4a_products'
Away; Shot 'c4_sales_ticked'
[U]::Click(632, 357); Start-Sleep 3; Keys ' '; Start-Sleep 6
Away; Shot 'c5_both'
ClickByName 'Load' 6; Start-Sleep 40
Away; Shot 'c6_loaded'

# ===== save a PBIX for the service demo
[U]::Click(309, 925); Start-Sleep 2
Keys '^s'; Start-Sleep 6; Keys 'Tidewell Sales'; Start-Sleep 2; Keys '{ENTER}'; Start-Sleep 15
Away; Shot 'c7_saved'
$pb = "$env:USERPROFILE\Documents\Tidewell Sales.pbix"; Write-Host "pbix exists: $(Test-Path $pb)"
if (Test-Path $pb) { Copy-Item $pb "$O\Tidewell Sales.pbix" }

# ===== Data source settings
ClickByName 'File' 5; Start-Sleep 5
Away; Shot 'd1_file'
DumpNames 'names_file.txt'
ClickAny @('Options and settings') 5; Start-Sleep 4
Away; Shot 'd2_options_menu'
DumpNames 'names_opts.txt'
ClickAny @('Data source settings') 5; Start-Sleep 6
Away; Shot 'd3_dss'
DumpNames 'names_dss.txt'
ClickAny @('Edit Permissions...','Edit Permissions') 5; Start-Sleep 5
Away; Shot 'd4_edit_perms'
DumpNames 'names_perms.txt'
ClickAny @('Edit...','Edit') 4; Start-Sleep 5
Away; Shot 'd5_edit_creds'
Keys '{ESC}'; Start-Sleep 3
Away; Shot 'd6_after_esc'

$rec.WaitForExit(5000) | Out-Null
Stop-Transcript
