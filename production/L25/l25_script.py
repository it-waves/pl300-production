# PL-300 Explained · Lesson 25 · Semi-additive and statistical measures
# Demo: Inventory weekly snapshots (Mondays, 2025, 13 products) related to DimDate; Stock SUM, Last Day (LASTDATE), Closing (LASTNONBLANK);
# Avg Order, Median, Std Dev on Sales[Revenue]; Year slicer = 2025.
LESSON = "LESSON 25"

SEGMENTS = [
 dict(id="cold", scene="l25cold", beats=[
  "Every Monday, the warehouse counts what's on the shelf. In January, that's about 900 items each time.",
  "Ask Power BI for January stock with a simple SUM, and it says 3,664. Four counts, added together.",
  "You can't add stock levels over time. In this lesson, you'll fix that, and then measure what a typical order really looks like.",
 ]),
 dict(id="title", scene="l25title", beats=[
  "Lesson twenty five. Semi additive and statistical measures.",
  "You'll see why SUM fails for stock.",
  "Build a correct closing balance.",
  "And use average, median and standard deviation, to describe your orders.",
 ]),
 dict(id="kinds", scene="l25kinds", beats=[
  "Measures come in three kinds.",
  "Additive measures, like revenue or units, can be summed across every dimension. Days, products, regions, all fine.",
  "Semi additive measures, like stock on hand or a bank balance, sum across products, but not across time.",
  "And non additive measures, like a percentage or an average, can't simply be summed at all.",
 ]),
 dict(id="snap", scene="l25snap", beats=[
  "Here's the Inventory table. It's a snapshot table. One row per product, per Monday, with the count on hand.",
  "Snapshot Date is related to the Date column in DimDate, so the date table can filter it, just like Sales.",
 ]),
 dict(id="sum", scene="l25sum", beats=[
  "First, the naive measure. Stock SUM equals SUM of On Hand.",
  "The calendar now covers twenty twenty five. January shows 3,664. That's four Mondays of stock, stacked on top of each other.",
  "And the total, 47,074, adds fifty two weeks together. No warehouse ever held that much.",
 ]),
 dict(id="lastday", scene="l25lastday", beats=[
  "So let's take only the last day of each month. Last Day equals CALCULATE of the sum, with LASTDATE of the dates.",
  "Most months are now blank. The last day of January is a Friday, and nobody counted stock that day.",
  "Only March and June show a number, because they happen to end on a Monday. LASTDATE returns the last date in the calendar, not the last date with data.",
 ]),
 dict(id="closing", scene="l25closing", beats=[
  "The fix is LASTNONBLANK. Closing equals CALCULATE of the sum, with LASTNONBLANK of the dates, where the stock isn't blank.",
  "LASTNONBLANK walks back to the last day that actually has a count. For January, that's Monday the twenty seventh, with 907 items.",
  "And the total row is now right too. It shows the year's closing stock, 864, the last count in December.",
 ]),
 dict(id="family", scene="l25family", beats=[
  "There's a family of closing balance helpers.",
  "CLOSINGBALANCEMONTH, QUARTER and YEAR return the value on the last day of the period. OPENINGBALANCE does the same for the day before it starts.",
  "They use the last calendar day, so they suit data counted every day. For weekly or irregular snapshots, use LASTNONBLANK, or LASTNONBLANKVALUE.",
  "And if you need average stock over a period, use AVERAGEX over the dates that have counts.",
 ]),
 dict(id="stats", scene="l25stats", beats=[
  "Now, statistics. How big is a typical order? Avg Order equals AVERAGE of Revenue.",
  "In January, the average order is about $402. But averages are pulled up by a few big orders.",
  "Median equals MEDIAN of Revenue. It's the middle order, when you line them all up. January's median is $318, well below the average. Most orders are small, and a few big tent sales lift the mean.",
  "Std Dev equals STDEV dot P of Revenue. It measures spread. In January it's about $360, almost as big as the average itself, so orders vary a lot.",
 ]),
 dict(id="statfam", scene="l25statfam", beats=[
  "Other basic statistical functions on the exam.",
  "MIN and MAX for the smallest and largest. COUNT, COUNTROWS and DISTINCTCOUNT for how many.",
  "STDEV dot S for a sample, STDEV dot P for the whole population. And PERCENTILE dot INC, for values like the ninetieth percentile.",
  "Each one also has an X version, like AVERAGEX or MEDIANX, that evaluates an expression row by row first.",
 ]),
 dict(id="exam", scene="l25exam", beats=[
  "On the exam, these are skills M two point five, create semi additive measures, and M two point four, use basic statistical functions.",
  "Stock, balance, or headcount at a point in time, think semi additive. Never SUM across dates.",
  "Snapshots not taken on the last calendar day, think LASTNONBLANK.",
  "Skewed values, and a typical one, think MEDIAN instead of AVERAGE.",
 ]),
 dict(id="mistakes", scene="l25mistakes", beats=[
  "Four common mistakes.",
  "One. Summing a balance across time.",
  "Two. Using LASTDATE on weekly snapshots, and getting blanks.",
  "Three. Reporting the average when the data is skewed. The median tells the truer story.",
  "Four. Mixing up STDEV dot S and STDEV dot P.",
 ]),
 dict(id="quiz", scene="l25quiz", beats=[
  "Knowledge check. Pause and answer these four.",
  "One. Stock on hand sums across products. Can it sum across months?",
  "Two. Why did LASTDATE show blanks for most months?",
  "Three. Which function returns the last date that has data?",
  "Four. Orders are mostly small, with a few very large ones. Which shows a typical order better, average or median?",
  "@PAUSE5",
  "One, no. It's semi additive. Two, the last calendar day had no snapshot. Three, LASTNONBLANK. And four, the median.",
 ]),
 dict(id="summary", scene="l25summary", beats=[
  "Let's recap.",
  "Semi additive measures, like stock, add up across products, but not across time.",
  "LASTNONBLANK returns the closing balance from the last day with data.",
  "AVERAGE, MEDIAN and STDEV dot P describe the middle and the spread of your values.",
  "Next, calculation groups. Apply time intelligence to any measure, without writing it again and again.",
  "If this helped you, please like the video, share it with someone learning Power BI, and subscribe for the next lesson.",
 ]),
]

CHAPTERS = [
 ('cold', 'Why SUM lies about stock'),
 ('title', 'Lesson goals'),
 ('kinds', 'Additive, semi-additive, non-additive'),
 ('snap', 'The inventory snapshot table'),
 ('sum', 'SUM across time fails'),
 ('lastday', 'LASTDATE and the blank months'),
 ('closing', 'Closing balance with LASTNONBLANK'),
 ('family', 'Closing and opening balance functions'),
 ('stats', 'AVERAGE, MEDIAN and STDEV.P'),
 ('statfam', 'More statistical functions'),
 ('exam', 'How this appears on PL-300'),
 ('mistakes', '4 common mistakes'),
 ('quiz', 'Knowledge check'),
 ('summary', 'Recap and next lesson'),
]
