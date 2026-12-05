# PL-300 Explained · Lesson 3 · Your first report in 15 minutes
# Demo: real Power BI Desktop (Nov 2026 release) on a Windows runner; data = tidewell_sales.csv,
# generated with Python Faker (seed 300): 1,989 orders, Jan–Dec 2025, revenue 1,336,480.
# Exam skills touched: P1.1 identify and connect to data sources (Text/CSV); V1.1 select an appropriate visual;
# V1.x slicers; V2.x configure interactions between visuals.
LESSON = "LESSON 03"

SEGMENTS = [
 dict(id="cold", scene="l3cold", beats=[
  "It's ten in the morning. Tidewell's sales director sends you a file and one request.",
  "A year of orders, as a CSV. And she wants a one page summary before her two o'clock meeting.",
  "Total revenue. Which regions sell the most. How sales move through the year. And a way to look at one product category at a time.",
  "In this lesson, you'll build exactly that, in real Power BI Desktop, from an empty screen to a finished report.",
 ]),
 dict(id="title", scene="l3title", beats=[
  "Lesson three. Your first report in fifteen minutes.",
  "You'll get Power BI Desktop and open it.",
  "Load a CSV file, and check that the data arrived correctly.",
  "Then build four visuals, make them work together, and save your report.",
 ]),
 dict(id="install", scene="l3install", beats=[
  "First, you need Power BI Desktop. It's free, and it runs on Windows.",
  "There are two ways to get it. The Microsoft Store, or a download from Microsoft's website.",
  "Microsoft recommends the Store version, because it updates itself every month. The downloaded version, you update yourself.",
  "On a Mac? Power BI Desktop doesn't run on a Mac, so use a Windows virtual machine, or a Windows P C.",
  "You don't need to sign in to build a report. Sign in only matters when you publish, which comes later in the course.",
  "When it opens, this is the home screen. Choose Blank report, and you get an empty canvas, ready for data.",
 ]),
 dict(id="data", scene="l3data", beats=[
  "Here's the file. Tidewell sales, for the year twenty twenty five.",
  "Each row is one order. One thousand nine hundred eighty nine of them.",
  "Order I D and order date. The region and product category. The product, and the customer.",
  "Then the numbers. Units sold, the unit price, and revenue, which is units times price.",
  "This data is generated with Python and a library called Faker, so it looks real, but no real customer is in it.",
 ]),
 dict(id="getdata", scene="l3getdata", beats=[
  "Time to load it. On the Home ribbon, open Get data.",
  "This menu lists the most common sources. Choose Text, slash, C S V.",
  "Power BI may offer its new Get Data experience. It's still in preview, so choose No thanks for now, and you get the familiar file dialog.",
  "In the file dialog, find tidewell sales dot C S V, and open it.",
  "Power BI shows a preview of the first rows. It has already split the columns at each comma, and used the first row as headers.",
  "You now have two choices. Load brings the data in as it is. Transform data opens Power Query, to clean it first. This file is clean, so choose Load.",
 ]),
 dict(id="check", scene="l3check", beats=[
  "The data is in. On the right, the Data pane shows one table, with every column as a field.",
  "Notice the sigma symbol next to Units, Unit Price, Revenue, and Order I D. That means Power BI will add those numbers up by default.",
  "Adding up order I Ds makes no sense. You'll fix field settings like that in the data modeling lessons.",
  "Before building anything, check the data. Open Table view.",
  "At the bottom, Power BI shows the row count. One thousand nine hundred eighty nine rows, which matches the file. Good. Back to Report view.",
 ]),
 dict(id="card", scene="l3card", beats=[
  "Visual one. Total revenue.",
  "In the Data pane, tick Revenue. Power BI creates a column chart, because that's its default for a number.",
  "One number deserves a card. With the visual selected, click the Card icon in the Visualizations pane.",
  "There it is. Sum of Revenue. Power BI rounds it to one million on the card. The exact total is one point three four million dollars, and you'll control number formats later in the course.",
 ]),
 dict(id="column", scene="l3column", beats=[
  "Visual two. Which regions sell the most?",
  "Click an empty part of the canvas first, so the next field starts a new visual instead of changing the card.",
  "Tick Region, then Revenue. Because you started with a text field, Power BI builds a table. Switch it to a clustered column chart, one column per region.",
  "Comparing categories side by side is exactly what a column chart is for. East sells the most, and Central the least.",
 ]),
 dict(id="line", scene="l3line", beats=[
  "Visual three. How do sales move through the year?",
  "Click empty canvas again. Tick Order Date, then Revenue.",
  "Change the visual to a line chart. Lines are the right choice for trends over time.",
  "At first you see a single point. Power BI split the date into a hierarchy, year, quarter, month and day, and it starts at the year. At the top of the visual, click the double arrow, Go to the next level, twice. Now it's months, and the summer peak appears.",
 ]),
 dict(id="slicer", scene="l3slicer", beats=[
  "Visual four. A way to look at one category at a time. That's a slicer.",
  "Click empty canvas, tick Category, and change the visual to a slicer.",
  "Now select Tents. Every other visual on the page filters to tents only. The card, the regions, the trend.",
  "This is interaction. By default, visuals on the same page filter each other. You'll learn to control it later in the course.",
  "Click a column, and the other visuals cross filter by that region too.",
 ]),
 dict(id="save", scene="l3save", beats=[
  "Last step. Save your work. Use File, then Save as, or press Control and S.",
  "Name it Tidewell sales, and Power BI saves a P B I X file. It holds the data, the model, and the report together.",
  "Fifteen minutes, one CSV, one page, four visuals. That's your first Power BI report.",
 ]),
 dict(id="mistakes", scene="l3mistakes", beats=[
  "Four common mistakes to avoid.",
  "One. Building before checking the data. Always confirm the row count and the columns first.",
  "Two. Changing a visual by accident. Click empty canvas before ticking the next field.",
  "Three. Showing one important number in a big chart. Use a card.",
  "Four. Using a line chart for categories, like regions. Lines are for time. Columns compare categories.",
 ]),
 dict(id="quiz", scene="l3quiz", beats=[
  "Knowledge check. Four quick questions.",
  "One. You need to clean a CSV before it reaches your report. Which button do you choose in the preview?",
  "Two. Which visual best shows a single total, like revenue for the year?",
  "Three. Which visual shows revenue by month?",
  "Four. Users want to filter the whole page to one product category. What do you add?",
  "@PAUSE5",
  "One, Transform data, which opens Power Query. Two, a card. Three, a line chart. And four, a slicer.",
 ]),
 dict(id="summary", scene="l3summary", beats=[
  "Let's recap.",
  "Power BI Desktop is free on Windows, and the Store version keeps itself updated.",
  "Get data, Text C S V, then Load, or Transform data to clean first. And always check the rows.",
  "Cards for single numbers, columns for categories, lines for time, slicers for filtering. Visuals on a page filter each other.",
  "In lesson four, you'll learn to turn a request like today's into clear requirements and measurable K P Is, before you build.",
  "If this helped you, please like the video, share it with someone learning Power BI, and subscribe for the next lesson.",
 ]),
]

CHAPTERS = [
 ('cold', 'The request'),
 ('title', 'Lesson goals'),
 ('install', 'Get Power BI Desktop'),
 ('data', 'The Tidewell sales CSV'),
 ('getdata', 'Get data: Text/CSV'),
 ('check', 'Check the data'),
 ('card', 'Visual 1: a card'),
 ('column', 'Visual 2: a column chart'),
 ('line', 'Visual 3: a line chart'),
 ('slicer', 'Visual 4: a slicer and interactions'),
 ('save', 'Save the PBIX file'),
 ('mistakes', '4 common mistakes'),
 ('quiz', 'Knowledge check'),
 ('summary', 'Recap and next lesson'),
]
