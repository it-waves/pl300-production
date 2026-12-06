# PL-300 Explained · Lesson 13 · Reference, duplicate, merge, append, data loading
# Demo: TidewellDB dbo.Sales, dbo.Sales2024, dbo.Products in the Power Query Editor.
LESSON = "LESSON 13"

SEGMENTS = [
 dict(id="cold", scene="l13cold", beats=[
  "This year's orders are in one table. Last year's orders are in another. And product costs are in a third.",
  "To answer one simple question, what did each order cost us, you need them together.",
  "In this lesson, you'll combine queries in Power Query, and control which ones load into your model.",
 ]),
 dict(id="title", scene="l13title", beats=[
  "Lesson thirteen. Combine queries.",
  "You'll choose between reference and duplicate.",
  "Merge queries to add columns, and append queries to add rows.",
  "And decide which queries load into the model.",
 ]),
 dict(id="refdup", scene="l13refdup", beats=[
  "Right click a query in the Queries pane. The menu has Duplicate, Reference, Enable load, and Include in report refresh.",
  "Choose Reference. The new query has one step, and its formula just says Sales. It starts from the result of Sales, so any change to Sales flows into it.",
  "Now choose Duplicate. The new query copies every step of Sales. From now on, the two are independent.",
  "Use reference to build on a query without repeating its steps. Use duplicate when you want a separate copy to change on its own.",
 ]),
 dict(id="merge", scene="l13merge", beats=[
  "Now, merge. With Sales selected, on the Home tab, open Merge Queries, and choose Merge Queries as New.",
  "In the top table, Sales, select the matching column, Product.",
  "For the second table, choose Products. Then select its Product column too. The matching columns are highlighted.",
  "Join kind is Left outer. All rows from the first table, and matching rows from the second. Choose OK.",
  "The new query has a Products column, with a table in every row. Select the expand icon, keep only Unit Cost, and choose OK. Now every order knows its cost.",
 ]),
 dict(id="joins", scene="l13joins", beats=[
  "Merge has six join kinds, and the exam loves them.",
  "Left outer keeps all rows from the first table. Right outer keeps all rows from the second. Full outer keeps all rows from both.",
  "Inner keeps only the rows that match in both tables.",
  "Left anti keeps rows from the first table with no match. Right anti does the same for the second. Anti joins are great for finding missing data.",
 ]),
 dict(id="append", scene="l13append", beats=[
  "Append is different. It stacks rows. Open Append Queries, and choose Append Queries as New.",
  "Choose two tables, or three or more. The first table is Sales. For the second table, choose Sales twenty twenty four.",
  "Choose OK. The new query holds both years, one under the other. Columns are matched by name, so keep the names the same.",
 ]),
 dict(id="load", scene="l13load", beats=[
  "Last, data loading. Not every query belongs in the model.",
  "Right click Products. Enable load is checked. Clear it.",
  "The query name turns italic. It still runs, and other queries can use it, but it won't load as a table. That keeps the model small and clean.",
  "Include in report refresh controls whether the query refreshes with the rest of the report.",
 ]),
 dict(id="choose", scene="l13choose", beats=[
  "So, which one should you use?",
  "Merge, to add columns from another table, like a lookup.",
  "Append, to add rows from tables with the same columns.",
  "Reference, to build on a query. Duplicate, for an independent copy.",
  "And disable load for staging queries you don't need in the model.",
 ]),
 dict(id="exam", scene="l13exam", beats=[
  "On the exam, these are skills three point seven, three point eight, and three point ten.",
  "Monthly files with the same columns, think append.",
  "Add a column from a lookup table, think merge.",
  "Find customers with no orders, think left anti join.",
  "A helper query that shouldn't appear in the model, think disable load.",
 ]),
 dict(id="mistakes", scene="l13mistakes", beats=[
  "Four common mistakes.",
  "One. Mixing up merge and append. Merge adds columns. Append adds rows.",
  "Two. Choosing inner join, and silently losing rows that don't match.",
  "Three. Appending tables with different column names. You get extra columns full of nulls.",
  "Four. Loading every staging query into the model.",
 ]),
 dict(id="quiz", scene="l13quiz", beats=[
  "Knowledge check. Pause and answer these four.",
  "One. You need Unit Cost from Products on every sale. Merge or append?",
  "Two. Which join kind returns only rows that match in both tables?",
  "Three. A new query should start from the result of another query. Reference or duplicate?",
  "Four. How do you stop a helper query from loading into the model?",
  "@PAUSE5",
  "One, merge. Two, inner join. Three, reference. And four, clear Enable load.",
 ]),
 dict(id="summary", scene="l13summary", beats=[
  "Let's recap.",
  "Reference builds on a query. Duplicate copies it.",
  "Merge adds columns, with six join kinds. Append adds rows.",
  "Clear Enable load for queries the model doesn't need.",
  "In lesson fourteen, you'll shape fact and dimension tables, and create keys for relationships.",
  "If this helped you, please like the video, share it with someone learning Power BI, and subscribe for the next lesson.",
 ]),
]

CHAPTERS = [
 ('cold', 'Data in three tables'),
 ('title', 'Lesson goals'),
 ('refdup', 'Reference vs duplicate'),
 ('merge', 'Merge queries'),
 ('joins', 'The six join kinds'),
 ('append', 'Append queries'),
 ('load', 'Enable load'),
 ('choose', 'Which one to use'),
 ('exam', 'How this appears on PL-300'),
 ('mistakes', '4 common mistakes'),
 ('quiz', 'Knowledge check'),
 ('summary', 'Recap and next lesson'),
]
