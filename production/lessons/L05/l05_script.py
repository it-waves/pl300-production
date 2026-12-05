# PL-300 Explained · Lesson 5 · Files, folders and the web  (Masterclass 2 · P1.1)
# Demo: real Power BI Desktop 2.160 (Nov 2026) on a Windows runner.
# Files: tidewell_reference.xlsx (Products: 13 rows; Targets: 12 months, 110000 / 700),
# C:\Tidewell\Monthly = 12 CSVs split from tidewell_sales.csv (1,989 rows) + sales_2026-01.csv (155 rows) added later.
# Web: https://en.wikipedia.org/wiki/List_of_national_parks_of_the_United_States (public page, anonymous access).
LESSON = "LESSON 05"

SEGMENTS = [
 dict(id="cold", scene="l5cold", beats=[
  "Real data is never in one place.",
  "At Tidewell, the product list and the monthly targets sit in an Excel workbook.",
  "Sales arrive as a new CSV file every month, saved into one folder.",
  "And the marketing team wants a public list of national parks, from a web page, to plan campaigns near them.",
  "Three kinds of source. In this lesson, you'll connect to all three, in real Power BI Desktop.",
 ]),
 dict(id="title", scene="l5title", beats=[
  "Lesson five. Files, folders, and the web. This starts masterclass two, get or connect to data.",
  "You'll connect to an Excel workbook, and choose its sheets.",
  "Combine a whole folder of CSV files into one table.",
  "And pull a table from a web page.",
 ]),
 dict(id="excel", scene="l5excel", beats=[
  "Start with Excel. On the Home ribbon, choose Excel workbook.",
  "If Power BI offers the new Get Data experience, choose No thanks, as you did in lesson three. Then pick the file, tidewell reference dot X L S X.",
  "The Navigator opens. It lists every sheet, and every named table, in the workbook. Here there are two sheets. Products and Targets.",
  "Click a name to preview it. Tick the box to include it. Tick both.",
  "Then choose Load. Two new tables appear in the Data pane.",
 ]),
 dict(id="folder", scene="l5folder", beats=[
  "Now the folder. Tidewell saves one sales file per month, twelve so far.",
  "Open Get data, and choose More, at the bottom of the menu. This opens the full list of connectors, grouped by type.",
  "Search for folder, select Folder, and choose Connect. Then enter the folder path.",
  "Power BI lists every file in the folder. Name, extension, dates, and a column called Content, which holds each file's data.",
  "Open the Combine menu, and choose Combine and Load.",
 ]),
 dict(id="combine", scene="l5combine", beats=[
  "Power BI uses one file as a sample, here the first file, to learn the format. Comma delimited, with headers.",
  "Every other file is combined the same way, so all files must share the same columns.",
  "Choose OK, and the twelve files become one table, called Monthly.",
 ]),
 dict(id="web", scene="l5web", beats=[
  "Now the web. Open Get data, and choose Web.",
  "Paste the address of the web page. Here, the Wikipedia list of national parks of the United States.",
  "Power BI asks how to access the page. It's public, so choose Anonymous, and Connect.",
  "The Navigator lists the tables it found in the page's H T M L, plus suggested tables it detected itself. Pick the one you need, check the preview, and Load.",
 ]),
 dict(id="check", scene="l5check", beats=[
  "Always check what you loaded. Open Table view.",
  "Monthly holds every order from all twelve files. Look at the row count at the bottom. It matches the original file.",
  "The national parks table came straight from the web page. The column names come from the page's own table.",
  "And Targets holds one row per month, from the Excel workbook.",
 ]),
 dict(id="refresh", scene="l5refresh", beats=[
  "Here's why the folder connector matters.",
  "A new month arrives. January twenty twenty six. Save the file into the same folder.",
  "Back in Power BI, choose Refresh. No new query, no copy and paste.",
  "The new file is picked up automatically. The row count grows, with the new month's orders.",
 ]),
 dict(id="exam", scene="l5exam", beats=[
  "On the exam, this is skill one point one. Identify and connect to data sources.",
  "If many files share the same columns, and new ones keep arriving, the answer is the Folder connector, combined.",
  "If the files are stored in SharePoint or OneDrive for work, use the SharePoint folder connector instead.",
  "And for a public web page, the Web connector with anonymous access.",
 ]),
 dict(id="mistakes", scene="l5mistakes", beats=[
  "Four common mistakes to avoid.",
  "One. Importing twelve monthly files one by one. Use the Folder connector.",
  "Two. Mixing different layouts in one folder. Every file must have the same columns.",
  "Three. Leaving other files in the folder, like a notes file. Keep the folder clean, or filter by extension.",
  "Four. Trusting a web page forever. If the page layout changes, the refresh can break.",
 ]),
 dict(id="quiz", scene="l5quiz", beats=[
  "Knowledge check. Four quick questions.",
  "One. Thirty six CSV files with the same columns, and one new file every month. Which connector?",
  "Two. Which pane lets you preview and tick sheets in an Excel workbook?",
  "Three. When combining files, what does Power BI use to learn the format?",
  "Four. A public web page with a table. Which access option do you choose?",
  "@PAUSE5",
  "One, the Folder connector. Two, the Navigator. Three, a sample file. And four, Anonymous.",
 ]),
 dict(id="summary", scene="l5summary", beats=[
  "Let's recap.",
  "Excel workbook opens the Navigator, where you pick sheets and tables.",
  "Folder, then Combine, turns many files with the same columns into one table, and Refresh picks up new files.",
  "Web connects to a page and finds its tables. Use Anonymous for public pages.",
  "In lesson six, you'll connect to a database and a shared semantic model, and change source settings.",
  "If this helped you, please like the video, share it with someone learning Power BI, and subscribe for the next lesson.",
 ]),
]

CHAPTERS = [
 ('cold', 'Data lives in many places'),
 ('title', 'Lesson goals'),
 ('excel', 'Connect to an Excel workbook'),
 ('folder', 'Connect to a folder'),
 ('combine', 'Combine files into one table'),
 ('web', 'Connect to a web page'),
 ('check', 'Check what you loaded'),
 ('refresh', 'Add a new file and refresh'),
 ('exam', 'How this appears on PL-300'),
 ('mistakes', '4 common mistakes'),
 ('quiz', 'Knowledge check'),
 ('summary', 'Recap and next lesson'),
]
