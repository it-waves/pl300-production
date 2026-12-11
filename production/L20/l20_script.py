# PL-300 Explained · Lesson 20 · Row context and iterators
# Demo: Line Total column, RELATED column, measure error without row context, SUMX fix, Gross Margin SUMX + RELATED, AVERAGEX.
LESSON = "LESSON 20"

SEGMENTS = [
 dict(id="cold", scene="l20cold", beats=[
  "Units times unit price. It works perfectly in a calculated column.",
  "Type the same formula into a measure, and Power BI throws an error.",
  "Same formula, different result. The reason is row context, and in this lesson you'll master it.",
 ]),
 dict(id="title", scene="l20title", beats=[
  "Lesson twenty. Row context and iterators.",
  "You'll see what row context is, and where it comes from.",
  "Use RELATED to reach another table.",
  "And use iterators like SUMX and AVERAGEX in measures.",
 ]),
 dict(id="what", scene="l20what", beats=[
  "Row context means, the current row.",
  "When DAX evaluates a formula for one row at a time, it knows which row it's on. So Units means the Units in this row.",
  "Calculated columns get row context automatically. Measures don't. A measure works on whole tables, filtered by the visual.",
 ]),
 dict(id="column", scene="l20column", beats=[
  "Here's row context in action. In table view, Sales has a new column.",
  "Line Total equals Units times Unit Price. Power BI evaluates it once for every row.",
  "Each row gets its own answer, stored in the table.",
 ]),
 dict(id="related", scene="l20related", beats=[
  "Unit cost is stored in the Products table, not in Sales. RELATED fetches it.",
  "Line Cost equals Units times RELATED of Products Unit Cost.",
  "For each sales row, RELATED follows the relationship to the one matching product. It needs row context, and a many to one relationship.",
 ]),
 dict(id="error", scene="l20error", beats=[
  "Now try the same idea as a measure. Bad Revenue equals Units times Unit Price.",
  "Power BI says a single value for column Units cannot be determined.",
  "A measure has no current row. Units could be any of almost two thousand rows, so DAX doesn't know which one you mean.",
 ]),
 dict(id="sumx", scene="l20sumx", beats=[
  "The fix is an iterator. Revenue SUMX equals SUMX of Sales, Units times Unit Price.",
  "SUMX walks through the Sales table one row at a time. For each row, it has row context, so it can calculate units times price.",
  "Then it adds up all the results. In the table, it matches Total Revenue, month by month.",
 ]),
 dict(id="family", scene="l20family", beats=[
  "SUMX is one of a family. Every function ending in X is an iterator.",
  "AVERAGEX averages the expression. MINX and MAXX find the smallest and largest. COUNTX counts.",
  "They all take two things. A table to walk through, and an expression to evaluate for each row.",
 ]),
 dict(id="margin", scene="l20margin", beats=[
  "Now combine them. Gross Margin equals SUMX of Sales, Units times, Unit Price minus RELATED Unit Cost.",
  "Inside SUMX there's row context, so RELATED works here too.",
  "And Average Line Value uses AVERAGEX, the average of units times price for each row.",
  "Add Gross Margin to the table, and you get margin by month, with no extra columns stored.",
 ]),
 dict(id="choose", scene="l20choose", beats=[
  "So when do you use a calculated column, and when an iterator?",
  "Need to slice or filter by the result? A column.",
  "Need a total that responds to filters? An iterator in a measure. It keeps the model smaller.",
 ]),
 dict(id="exam", scene="l20exam", beats=[
  "On the exam, this is skill M two point seven, iterators, calculated columns, and calculated tables.",
  "A measure error about a single value for a column, think, add an iterator.",
  "Need a value from the one side table in a column, think RELATED.",
  "Total of a row by row expression, think SUMX.",
 ]),
 dict(id="mistakes", scene="l20mistakes", beats=[
  "Four common mistakes.",
  "One. Writing column math directly in a measure.",
  "Two. Using RELATED in the wrong direction, from the one side.",
  "Three. Storing a column just to sum it later.",
  "Four. Thinking SUM and SUMX are the same. SUM adds one column. SUMX evaluates an expression first.",
 ]),
 dict(id="quiz", scene="l20quiz", beats=[
  "Knowledge check. Pause and answer these four.",
  "One. Which gets row context automatically, a calculated column or a measure?",
  "Two. Which function fetches a value from the one side of a relationship?",
  "Three. A measure needs units times price for every row, then the total. Which function?",
  "Four. What two arguments does every X iterator take?",
  "@PAUSE5",
  "One, a calculated column. Two, RELATED. Three, SUMX. And four, a table and an expression.",
 ]),
 dict(id="summary", scene="l20summary", beats=[
  "Let's recap.",
  "Row context is the current row. Calculated columns have it. Measures don't.",
  "RELATED reaches the one side table, using row context.",
  "Iterators like SUMX and AVERAGEX create row context inside a measure.",
  "Next, filter context. How slicers and visuals decide which rows a measure sees.",
  "If this helped you, please like the video, share it with someone learning Power BI, and subscribe for the next lesson.",
 ]),
]

CHAPTERS = [
 ('cold', 'Same formula, different result'),
 ('title', 'Lesson goals'),
 ('what', 'What row context is'),
 ('column', 'Row context in a calculated column'),
 ('related', 'RELATED'),
 ('error', 'Why the measure fails'),
 ('sumx', 'SUMX: the fix'),
 ('family', 'The X iterator family'),
 ('margin', 'Gross margin with SUMX and RELATED'),
 ('choose', 'Column or iterator?'),
 ('exam', 'How this appears on PL-300'),
 ('mistakes', '4 common mistakes'),
 ('quiz', 'Knowledge check'),
 ('summary', 'Recap and next lesson'),
]
