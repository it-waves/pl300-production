# PL-300 Explained · Lesson 12 · Group, pivot, unpivot, transpose, JSON
# Demo: TidewellDB dbo.Sales, dbo.RegionTargets, dbo.OrderEvents in the Power Query Editor, Power BI Desktop.
LESSON = "LESSON 12"

SEGMENTS = [
 dict(id="cold", scene="l12cold", beats=[
  "Your data is clean, but it isn't the right shape.",
  "Targets arrive as one column per month. Events arrive as JSON text. And the manager only wants one total per region.",
  "In this lesson, you'll reshape whole tables in Power Query, with just a few clicks.",
 ]),
 dict(id="title", scene="l12title", beats=[
  "Lesson twelve. Group, pivot, unpivot, and transpose.",
  "You'll group and summarize rows.",
  "Turn columns into rows, and rows back into columns.",
  "And turn semi structured JSON into a proper table.",
 ]),
 dict(id="group", scene="l12group", beats=[
  "Start with Sales. Select the Region column, then on the Transform tab, choose Group By.",
  "Basic groups by one column. Advanced lets you group by several columns, and add several aggregations.",
  "Name the new column Total Revenue. Under Operation, the list shows Sum, Average, Median, Min, Max, Count Rows, and more. Choose Sum.",
  "Then choose the column to add up, Revenue.",
  "Choose OK. Nearly two thousand rows become one row per region, with its total revenue.",
 ]),
 dict(id="unpivot", scene="l12unpivot", beats=[
  "Now the region targets. There's one column for each month. That's easy to read, but hard to analyze, because you can't filter or chart by month.",
  "Select Region, and on the Transform tab, open the Unpivot Columns menu. Choose Unpivot Other Columns.",
  "Every month column becomes rows. An Attribute column holds the month, and a Value column holds the target. Five rows became twenty.",
  "Unpivot Other Columns is the safe choice. If a new month column appears later, it's unpivoted too.",
 ]),
 dict(id="pivot", scene="l12pivot", beats=[
  "Pivot does the opposite. Select the Attribute column, and choose Pivot Column.",
  "Each month name becomes a new column. For Values Column, choose Value. Under Advanced options, the aggregate is Sum.",
  "Choose OK, and the table is wide again, one column per month.",
 ]),
 dict(id="transpose", scene="l12transpose", beats=[
  "Transpose flips the whole table. Rows become columns, and columns become rows.",
  "The regions are now in the first row, and the headers are generic. Choose Use First Row as Headers, and each region becomes a column name.",
  "Use transpose for data that arrives sideways, like some report exports.",
 ]),
 dict(id="json", scene="l12json", beats=[
  "Last, semi structured data. Order Events has a Payload column, and every value is a JSON text.",
  "Select Payload. On the Transform tab, open Parse, and choose JSON.",
  "Each value becomes a Record. A record is a set of fields, like order ID, channel, and customer.",
  "Select the expand icon in the header, choose the fields you want, and choose OK. Nested records, like customer, expand the same way. Lists expand to new rows.",
 ]),
 dict(id="choose", scene="l12choose", beats=[
  "So when do you use each one?",
  "Group by, to summarize rows to a coarser grain.",
  "Unpivot, when values are spread across many columns, like months.",
  "Pivot, to spread values from rows into columns.",
  "Transpose, for a table that's on its side.",
  "And parse, then expand, for JSON and XML.",
 ]),
 dict(id="exam", scene="l12exam", beats=[
  "On the exam, these are skills three point three, three point four, and three point five.",
  "One column per month, and you need a date column, think unpivot other columns.",
  "Summarize rows by a category, think group by.",
  "A column of JSON text, think parse, then expand.",
 ]),
 dict(id="mistakes", scene="l12mistakes", beats=[
  "Four common mistakes.",
  "One. Using Unpivot Only Selected Columns. New columns added later are missed.",
  "Two. Grouping too early. Detail you'll need later is gone for good.",
  "Three. Pivoting a column with duplicate keys, without an aggregate. You get errors.",
  "Four. Forgetting Use First Row as Headers after a transpose.",
 ]),
 dict(id="quiz", scene="l12quiz", beats=[
  "Knowledge check. Pause and answer these four.",
  "One. Targets arrive with one column per month. Which transform fixes it?",
  "Two. You need total revenue per region. Which feature?",
  "Three. Rows have become columns, and columns rows. Which transform flips it back?",
  "Four. A column holds JSON text. What are the two steps?",
  "@PAUSE5",
  "One, unpivot other columns. Two, group by. Three, transpose. And four, parse JSON, then expand.",
 ]),
 dict(id="summary", scene="l12summary", beats=[
  "Let's recap.",
  "Group by summarizes rows. Unpivot turns columns into rows. Pivot turns rows into columns. Transpose flips the table.",
  "Parse and expand turn JSON into a table.",
  "In lesson thirteen, you'll combine queries. Reference or duplicate, merge and append, and control which queries load.",
  "If this helped you, please like the video, share it with someone learning Power BI, and subscribe for the next lesson.",
 ]),
]

CHAPTERS = [
 ('cold', 'Data in the wrong shape'),
 ('title', 'Lesson goals'),
 ('group', 'Group By: total per region'),
 ('unpivot', 'Unpivot other columns'),
 ('pivot', 'Pivot column'),
 ('transpose', 'Transpose a table'),
 ('json', 'Parse JSON and expand'),
 ('choose', 'Which one to use'),
 ('exam', 'How this appears on PL-300'),
 ('mistakes', '4 common mistakes'),
 ('quiz', 'Knowledge check'),
 ('summary', 'Recap and next lesson'),
]
