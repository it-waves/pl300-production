# PL-300 Explained · Lesson 19 · First measures, quick measures, and column vs measure vs table
# Demo: Total Revenue (SUM), Order Count (COUNTROWS), Avg Order Value (DIVIDE), quick measure pane, Line Total column, Category List table.
LESSON = "LESSON 19"

SEGMENTS = [
 dict(id="cold", scene="l19cold", beats=[
  "The manager asks three questions. What's our revenue? How many orders? And what's the average order worth?",
  "You could add columns for each. But the right tool is a measure.",
  "In this lesson, you'll write your first measures, and learn when to use a column, a measure, or a table.",
 ]),
 dict(id="title", scene="l19title", beats=[
  "Lesson nineteen. Your first measures.",
  "You'll write measures with SUM, COUNTROWS, and DIVIDE.",
  "Build one with quick measures.",
  "And choose between a calculated column, a measure, and a calculated table.",
 ]),
 dict(id="what", scene="l19what", beats=[
  "A measure is a formula that runs when a visual asks for it.",
  "It isn't stored in the table. It's calculated for each cell of the visual, using the filters on that cell.",
  "So one measure gives the total for January in one row, and for February in the next.",
 ]),
 dict(id="first", scene="l19first", beats=[
  "Select the Sales table, and on the Home tab, choose New measure.",
  "Type Total Revenue equals SUM of Sales Revenue, and press Enter.",
  "The measure appears in the Data pane with a calculator icon. Add it to the table, and each month gets its own total.",
 ]),
 dict(id="more", scene="l19more", beats=[
  "Next, Order Count equals COUNTROWS of Sales. It counts the rows, so one row means one order.",
  "Now Average Order Value equals DIVIDE, Total Revenue, by Order Count.",
  "Measures can use other measures. And DIVIDE returns blank instead of an error when the divisor is zero.",
  "Add them to the table visual, and every month is calculated on the fly.",
 ]),
 dict(id="quick", scene="l19quick", beats=[
  "Don't want to write the DAX yourself? Choose Quick measure.",
  "Pick a calculation, like average per category. Then fill in the base value, such as Total Revenue, and the category, such as Month, and choose Add.",
  "Power BI writes the DAX for you. Open it afterwards and read it. It's a great way to learn.",
 ]),
 dict(id="column", scene="l19column", beats=[
  "Now the other two tools. In table view, choose New column.",
  "Line Total equals Units times Unit Price. Press Enter.",
  "A calculated column works row by row, and its value is stored in every row. Use it when you need to slice, filter, or group by the result.",
 ]),
 dict(id="table", scene="l19table", beats=[
  "And a calculated table builds a whole new table from a formula. Category List equals DISTINCT of Sales Category.",
  "You've already used one. The date table in lesson seventeen was a calculated table.",
 ]),
 dict(id="choose", scene="l19choose", beats=[
  "So how do you choose?",
  "Need a number that changes with filters, like a total or an average? Use a measure. This is the default.",
  "Need a value per row, to slice or group by? Use a calculated column. Better still, create it in Power Query.",
  "Need a whole new table, like a date table? Use a calculated table.",
 ]),
 dict(id="exam", scene="l19exam", beats=[
  "On the exam, these are skills M two point one, M two point six, and M one point five.",
  "A total that must respond to slicers, think measure.",
  "A value used on an axis, or in a slicer, think calculated column.",
  "Need DAX without writing it, think quick measure.",
 ]),
 dict(id="mistakes", scene="l19mistakes", beats=[
  "Four common mistakes.",
  "One. Using a calculated column for totals. It bloats the model.",
  "Two. Dividing with a slash, and getting errors on zero. Use DIVIDE.",
  "Three. Putting measures in random tables. Keep them together.",
  "Four. Using the default sum on a column, instead of an explicit measure.",
 ]),
 dict(id="quiz", scene="l19quiz", beats=[
  "Knowledge check. Pause and answer these four.",
  "One. Which is calculated at query time, using the filters on each cell?",
  "Two. Which function divides safely, returning blank for zero?",
  "Three. You need a slicer on a value computed per row. What do you create?",
  "Four. Which feature writes the DAX for you from a template?",
  "@PAUSE5",
  "One, a measure. Two, DIVIDE. Three, a calculated column. And four, quick measures.",
 ]),
 dict(id="summary", scene="l19summary", beats=[
  "Let's recap.",
  "Measures are calculated on the fly, in filter context. They're your default.",
  "Calculated columns are stored per row. Use them to slice and group.",
  "Calculated tables build new tables. Quick measures write DAX from templates.",
  "Next, row context and iterators. How SUMX works, row by row.",
  "If this helped you, please like the video, share it with someone learning Power BI, and subscribe for the next lesson.",
 ]),
]

CHAPTERS = [
 ('cold', 'Three questions, one tool'),
 ('title', 'Lesson goals'),
 ('what', 'What a measure is'),
 ('first', 'Your first measure: SUM'),
 ('more', 'COUNTROWS and DIVIDE'),
 ('quick', 'Quick measures'),
 ('column', 'Calculated column'),
 ('table', 'Calculated table'),
 ('choose', 'Column, measure or table?'),
 ('exam', 'How this appears on PL-300'),
 ('mistakes', '4 common mistakes'),
 ('quiz', 'Knowledge check'),
 ('summary', 'Recap and next lesson'),
]
