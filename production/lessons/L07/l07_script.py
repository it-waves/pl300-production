# PL-300 Explained · Lesson 7 · Import, DirectQuery or Direct Lake (P1.3)
# Demo: SQL Server Express (localhost\SQLEXPRESS) on a Windows runner, TidewellDB dbo.Sales (1,989 rows,
# 1,336,480 revenue); Power BI Desktop 2.160. Connected in DirectQuery, then switched to Import.
# Direct Lake needs Fabric capacity: taught with a clearly labelled illustration.
LESSON = "LESSON 07"

SEGMENTS = [
 dict(id="cold", scene="l7cold", beats=[
  "Tidewell's sales manager asks two questions. Why does my report take three seconds to load? And why doesn't it show this morning's orders?",
  "Both answers come from one setting, that most beginners never look at. The storage mode.",
  "Today you'll see the three storage modes for real, and learn exactly when to choose each one.",
 ]),
 dict(id="title", scene="l7title", beats=[
  "Lesson seven. Import, DirectQuery, or Direct Lake.",
  "You'll connect to SQL Server in DirectQuery mode, and watch what changes.",
  "Measure a visual with Performance analyzer.",
  "Switch a table to Import, and learn why that door only opens one way.",
  "And see how Direct Lake in Microsoft Fabric gives you the best of both.",
 ]),
 dict(id="three", scene="l7three", beats=[
  "First, the big picture. Every table in a semantic model has a storage mode, and it decides where the data lives when a visual asks for it.",
  "Import copies the data into the model, compressed in memory. Visuals are fast, but the data is only as fresh as the last refresh.",
  "DirectQuery stores no data. Every time a visual needs numbers, Power BI sends a query to the source. The data is current, but each visual waits for the database.",
  "Direct Lake reads Delta tables straight from OneLake in Microsoft Fabric, and loads only the columns a query needs into memory. Fast like Import, fresh like DirectQuery.",
 ]),
 dict(id="dq", scene="l7dq", beats=[
  "Let's see DirectQuery for real. On the Home ribbon, choose SQL Server.",
  "The server is local host, backslash, SQL Express, and the database is Tidewell D B.",
  "This time, under Data connectivity mode, select DirectQuery, and choose OK.",
  "Sign in with your current Windows credentials, accept the encryption warning on this test server, then tick the Sales table in the Navigator, and choose Load.",
 ]),
 dict(id="loaded", scene="l7loaded", beats=[
  "Notice what didn't happen. There was no long load of one thousand nine hundred eighty nine rows. Power BI only read the table's structure.",
  "Now look at the bottom right corner of the status bar. Storage Mode, DirectQuery, click to change. That's your first clue to which mode a report uses.",
  "Tick Revenue, and choose the Card visual. One point three four million. That number was calculated by SQL Server, the moment the visual asked for it.",
  "And look at the view icons on the left. Report view, Model view, and DAX query view. Table view is gone, because there's no copy of the data in the model to show.",
 ]),
 dict(id="perf", scene="l7perf", beats=[
  "To see the queries, open the Optimize ribbon, and choose Performance analyzer.",
  "Choose Start recording, then Refresh visuals. Every visual on the page is timed.",
  "Expand the Card row. The time is split into parts, and one of them is Direct query. That's the time spent waiting for SQL Server to answer.",
  "With Import, that row doesn't appear, because the data is already in memory. Performance analyzer is how you prove where the time goes.",
 ]),
 dict(id="model", scene="l7model", beats=[
  "The storage mode belongs to each table, not to the whole report. Open Model view, and select the Sales table.",
  "In the Properties pane, expand Advanced. Here's Storage mode, set to DirectQuery.",
  "The list offers three choices. Import, DirectQuery, and Dual.",
 ]),
 dict(id="dual", scene="l7dual", beats=[
  "Dual is the clever one. A Dual table is stored in memory, and it can also be queried directly.",
  "Power BI picks the faster path for each query. When a Dual table is used with Import tables, it answers from memory. When it's used with DirectQuery tables, it joins them at the source.",
  "That makes Dual ideal for small dimension tables, like Products or Dates, in a composite model, where some tables are Import, and some are DirectQuery.",
 ]),
 dict(id="switch", scene="l7switch", beats=[
  "Now the sales manager says, the reports must be faster, and yesterday's data is fine. That's a job for Import.",
  "Select the storage mode text in the status bar. Power BI offers to switch every table to Import mode, and warns you that this change can't be undone.",
  "Confirm, and Power BI loads all one thousand nine hundred eighty nine rows into the model. Here they are, in Table view.",
  "Table view is back on the left, because the data now lives in the model. And in Model view, the storage mode is greyed out at Import. It's locked.",
  "Remember the rule. DirectQuery to Import, allowed. Import to DirectQuery, not allowed. To go back, you'd have to connect again, so choose carefully at the start.",
 ]),
 dict(id="lake", scene="l7lake", beats=[
  "The third mode, Direct Lake, only exists in Microsoft Fabric, so it needs a Fabric capacity. This part is an illustration.",
  "In Fabric, data lands in a lakehouse or a warehouse, as Delta tables. Underneath, they're Parquet files, stored in OneLake.",
  "A Direct Lake model doesn't copy those files. When a visual needs a column, the engine loads that column into memory, straight from the files.",
  "There's no long import refresh. When new data lands, the model simply points at the latest version of each Delta table. That step is called framing.",
  "There are two flavors. Direct Lake on OneLake never falls back. Direct Lake on SQL endpoints can fall back to DirectQuery, for example when a query uses a SQL view, and fallback is slower.",
 ]),
 dict(id="choose", scene="l7choose", beats=[
  "So how do you choose?",
  "Choose Import for the fastest reports, full DAX and Power Query features, and data that only needs to refresh a few times a day.",
  "Choose DirectQuery when the data is too big to copy, it changes every few minutes, or security rules say it must stay in the source.",
  "Choose Direct Lake when your data is already in Fabric as Delta tables, and you want Import speed without long refreshes.",
  "And choose Dual for shared dimension tables in a composite model.",
 ]),
 dict(id="exam", scene="l7exam", beats=[
  "On the exam, this is skill one point three. Choose between DirectQuery, Import, and Direct Lake.",
  "Look for the clue words. Near real time, or very large data, points to DirectQuery.",
  "Best performance, or offline analysis, points to Import.",
  "Fabric, lakehouse, or OneLake, points to Direct Lake.",
  "And a dimension table shared by Import and DirectQuery tables points to Dual.",
 ]),
 dict(id="mistakes", scene="l7mistakes", beats=[
  "Four common mistakes.",
  "One. Choosing DirectQuery just because it sounds more current. If the data changes once a day, Import is faster and simpler.",
  "Two. Forgetting that every DirectQuery visual waits for the source. A slow database means a slow report.",
  "Three. Building a model in Import, then hoping to switch to DirectQuery later. That switch isn't allowed.",
  "Four. Thinking Direct Lake works anywhere. It needs Delta tables in Fabric, and a Fabric capacity.",
 ]),
 dict(id="quiz", scene="l7quiz", beats=[
  "Knowledge check. Pause and answer these four.",
  "One. Users need sales data that's at most five minutes old, from a very large SQL database. Which mode?",
  "Two. Which mode lets one table answer from memory or from the source, whichever is faster?",
  "Three. Your model is in Import mode. Can you switch its tables to DirectQuery?",
  "Four. Your data is stored as Delta tables in a Fabric lakehouse. Which mode avoids long refreshes, and keeps Import speed?",
  "@PAUSE5",
  "One, DirectQuery. Two, Dual. Three, no, only DirectQuery to Import is allowed. And four, Direct Lake.",
 ]),
 dict(id="summary", scene="l7summary", beats=[
  "Let's recap.",
  "Import copies data into memory. It's fast, but only as fresh as the last refresh.",
  "DirectQuery leaves the data in the source, and queries it for every visual. You saw the status bar, the missing Table view, and the Direct query time in Performance analyzer.",
  "Dual can do both, and Direct Lake reads Delta tables from OneLake in Fabric.",
  "In lesson eight, you'll make your queries flexible with parameters, so one report can switch servers, folders, or date ranges, without editing a single step.",
  "If this helped you, please like the video, share it with someone learning Power BI, and subscribe for the next lesson.",
 ]),
]

CHAPTERS = [
 ('cold', 'Slow report or stale data?'),
 ('title', 'Lesson goals'),
 ('three', 'The three storage modes'),
 ('dq', 'Connect with DirectQuery'),
 ('loaded', 'What changes in DirectQuery'),
 ('perf', 'Performance analyzer'),
 ('model', 'Storage mode per table'),
 ('dual', 'Dual mode explained'),
 ('switch', 'Switch DirectQuery to Import'),
 ('lake', 'Direct Lake in Fabric'),
 ('choose', 'Which mode to choose'),
 ('exam', 'How this appears on PL-300'),
 ('mistakes', '4 common mistakes'),
 ('quiz', 'Knowledge check'),
 ('summary', 'Recap and next lesson'),
]
