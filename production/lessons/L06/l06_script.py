# PL-300 Explained · Lesson 6 · Databases, shared models and source settings (P1.1, P1.2)
# Demo: SQL Server Express (localhost\SQLEXPRESS) on a Windows runner; TidewellDB with dbo.Sales (1,989 rows,
# 1,336,480 revenue) and dbo.Products (13 rows); Power BI Desktop 2.160. Shared semantic model shown in the
# Power BI service (signed-in browser) — see the shared segment.
LESSON = "LESSON 06"

SEGMENTS = [
 dict(id="cold", scene="l6cold", beats=[
  "Tidewell's IT team has moved the sales data out of CSV files, and into a SQL Server database.",
  "And the finance team has already built a trusted semantic model, that everyone is supposed to use.",
  "So today, you won't load files. You'll connect to a database, reuse a shared model instead of rebuilding it, and control how Power BI signs in to each source.",
 ]),
 dict(id="title", scene="l6title", beats=[
  "Lesson six. Databases, shared models, and source settings.",
  "You'll connect to SQL Server, and choose between Import and DirectQuery.",
  "Connect to a shared semantic model, with a live connection.",
  "And manage credentials and privacy levels in data source settings.",
 ]),
 dict(id="sql", scene="l6sql", beats=[
  "On the Home ribbon, choose SQL Server.",
  "Enter the server name. Here it's local host, backslash, SQL Express, a real SQL Server instance on this machine. Then the database, Tidewell D B.",
  "Next, the data connectivity mode. Import copies the data into the model. DirectQuery leaves it in the database, and sends a query every time a visual needs data. Lesson seven covers that choice in depth. For now, Import.",
  "Advanced options lets you set a command timeout, or write your own SQL statement. Leave them empty, and choose OK.",
 ]),
 dict(id="creds", scene="l6creds", beats=[
  "Now Power BI asks how to sign in. Windows uses your Windows account. Database uses a SQL Server user name and password. Microsoft account is for cloud databases like Azure SQL.",
  "This server trusts Windows sign in, so choose Use my current credentials, and Connect.",
  "And here's a real warning. Power BI tried an encrypted connection, and the server doesn't have a trusted certificate.",
  "On a local test server, choosing OK connects without encryption. At work, ask the database team to enable encryption, instead of turning it off.",
 ]),
 dict(id="nav", scene="l6nav", beats=[
  "The Navigator lists the tables in Tidewell D B. Products and Sales.",
  "Select each one, tick it, and check the preview. One thousand nine hundred eighty nine sales rows, the same data as before, now coming from a database.",
  "Choose Load, and both tables arrive in the model.",
 ]),
 dict(id="dss", scene="l6dss", beats=[
  "Every source you connect to is remembered, with its credentials and privacy level. To manage them, open File, then Options and settings, then Data source settings.",
  "Here's the list. Select a source, and you can change its location, edit its permissions, or clear them.",
  "Edit Permissions shows the credentials Power BI uses, whether the connection is encrypted, and the privacy level for this source.",
  "If a password changes, or you move to a new server, this is where you fix it, without rebuilding anything.",
 ]),
 dict(id="privacy", scene="l6privacy", beats=[
  "So what are privacy levels? They control which sources may share data with each other, when Power Query combines them.",
  "Private is for sensitive data, like salaries. It is never sent to another source.",
  "Organizational data can be shared with other organizational sources, but not with public ones.",
  "Public is for data anyone can see, like the national parks web page.",
  "And None means no level has been set yet. When levels clash, Power Query stops the combine, to protect your data.",
 ]),
 dict(id="shared", scene="l6shared", beats=[
  "Now, the shared semantic model. The finance team published Tidewell Sales to the Power BI service.",
  "Instead of rebuilding it, other analysts connect to it. In Desktop, that's Get data, then Power BI semantic models.",
  "That creates a live connection. The report stores no data of its own. It uses the shared model, its tables, relationships, and measures.",
  "In the service, you can do the same. Open the semantic model, and create a report from it.",
  "One model, many reports. When finance fixes a measure, every connected report gets the fix.",
 ]),
 dict(id="exam", scene="l6exam", beats=[
  "On the exam, these are skills one point one and one point two.",
  "If users need data that's as fresh as the source, think DirectQuery. If they need the fastest reports, think Import.",
  "If several teams must use the same numbers, connect to a shared semantic model.",
  "And if a password changes, or a server moves, the answer is data source settings.",
 ]),
 dict(id="mistakes", scene="l6mistakes", beats=[
  "Four common mistakes to avoid.",
  "One. Rebuilding a model that already exists. Connect to the shared semantic model.",
  "Two. Turning off encryption at work. Ask for a proper certificate instead.",
  "Three. Setting every source to None, and hiding real privacy problems.",
  "Four. Recreating a report when a server moves. Change the source in data source settings.",
 ]),
 dict(id="quiz", scene="l6quiz", beats=[
  "Knowledge check. Four quick questions.",
  "One. The SQL password changed, and refresh fails. Where do you update it?",
  "Two. A table of salaries should never be sent to another source. Which privacy level?",
  "Three. Three teams must report from one trusted model. What do you connect to?",
  "Four. Which connectivity mode copies the data into the model?",
  "@PAUSE5",
  "One, data source settings. Two, Private. Three, a shared semantic model. And four, Import.",
 ]),
 dict(id="summary", scene="l6summary", beats=[
  "Let's recap.",
  "SQL Server needs a server, a database, a connectivity mode, and credentials.",
  "A shared semantic model gives you a live connection to one trusted model.",
  "Data source settings is where you change sources, credentials, and privacy levels.",
  "In lesson seven, you'll compare Import, DirectQuery, and Direct Lake, and learn when to choose each one.",
  "If this helped you, please like the video, share it with someone learning Power BI, and subscribe for the next lesson.",
 ]),
]

CHAPTERS = [
 ('cold', 'Data moves to a database'),
 ('title', 'Lesson goals'),
 ('sql', 'Connect to SQL Server'),
 ('creds', 'Credentials and the encryption warning'),
 ('nav', 'Pick tables in the Navigator'),
 ('dss', 'Data source settings'),
 ('privacy', 'Privacy levels explained'),
 ('shared', 'Connect to a shared semantic model'),
 ('exam', 'How this appears on PL-300'),
 ('mistakes', '4 common mistakes'),
 ('quiz', 'Knowledge check'),
 ('summary', 'Recap and next lesson'),
]
