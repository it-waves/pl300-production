# PL-300 Explained · Lesson 11 · Data types and new columns
# Demo: TidewellDB dbo.Sales in the Power Query Editor, Power BI Desktop 2.160.
LESSON = "LESSON 11"

SEGMENTS = [
 dict(id="cold", scene="l11cold", beats=[
  "The data is clean. Now the business wants more from it.",
  "Prices shown as money, orders tagged as bulk or single, a revenue check, and the month name for every order.",
  "None of that is in the source. You'll build all of it in Power Query, without writing a single line of code by hand, except one tiny formula.",
 ]),
 dict(id="title", scene="l11title", beats=[
  "Lesson eleven. Data types and new columns.",
  "You'll choose the right data type for each column.",
  "Add a conditional column, and a custom column.",
  "And let Power Query write the formula for you, with column from examples.",
 ]),
 dict(id="types", scene="l11types", beats=[
  "Every column has a data type, and the icon in its header shows it.",
  "Select the icon on Unit Price. The list shows every type. Decimal number, fixed decimal number, whole number, percentage, dates and times, text, true or false, and binary.",
  "Choose Fixed decimal number. The icon becomes a dollar sign. Fixed decimal keeps four decimal places, which avoids rounding errors with money.",
  "The type matters. It decides which statistics, transforms, and DAX functions work on a column, and it affects model size.",
 ]),
 dict(id="cond", scene="l11cond", beats=[
  "Next, tag each order. On the Add Column tab, choose Conditional Column.",
  "Name it Order Size. If Units is greater than or equal to four, the output is Bulk.",
  "Otherwise, Else, the output is Single. You can add more clauses, and they're checked from top to bottom.",
  "Choose OK. Every row now says Bulk or Single, and a new applied step records the rule.",
 ]),
 dict(id="custom", scene="l11custom", beats=[
  "Now a custom column. Choose Custom Column on the Add Column tab.",
  "Name it Revenue Check, and write the formula. Units, multiplied by Unit Price. Double click a column in the list to insert it, with square brackets.",
  "Choose OK. You can compare it with Revenue, to be sure the source adds up. A custom column can use any M function, not just arithmetic.",
 ]),
 dict(id="examples", scene="l11examples", beats=[
  "The most magical one is Column From Examples.",
  "A new empty column appears. In the first row, the order date is January the first. Type January, and press Enter.",
  "Power Query works out the rule. The pane shows the transform it chose, Date dot Month Name of Order Date, and fills in every row.",
  "Choose OK, and you have a month name column, and the M code that produces it.",
 ]),
 dict(id="choose", scene="l11choose", beats=[
  "So which one should you use?",
  "Conditional column, for simple if, then, else rules, built with dropdowns.",
  "Custom column, when you need a formula, or a function.",
  "And column from examples, when it's easier to show the result than to describe it.",
 ]),
 dict(id="exam", scene="l11exam", beats=[
  "On the exam, these are skills three point one and three point two. Select appropriate column data types, and create and transform columns.",
  "Money values with rounding problems, think fixed decimal number.",
  "If, then, else rules without code, think conditional column.",
  "A new column you can describe with a sample value, think column from examples.",
 ]),
 dict(id="mistakes", scene="l11mistakes", beats=[
  "Four common mistakes.",
  "One. Leaving numbers as text. Sums and averages won't work.",
  "Two. Using decimal number for money. Use fixed decimal to avoid tiny rounding errors.",
  "Three. Getting the order of conditional clauses wrong. The first match wins.",
  "Four. Adding columns in DAX that could have been built in Power Query. Shape data as early as possible.",
 ]),
 dict(id="quiz", scene="l11quiz", beats=[
  "Knowledge check. Pause and answer these four.",
  "One. Which data type is best for prices?",
  "Two. You need an if, then, else column without writing code. Which tool?",
  "Three. Where do you write a formula like Units times Unit Price?",
  "Four. You type a sample value, and Power Query writes the formula. What's the feature called?",
  "@PAUSE5",
  "One, fixed decimal number. Two, conditional column. Three, custom column. And four, column from examples.",
 ]),
 dict(id="summary", scene="l11summary", beats=[
  "Let's recap.",
  "Set the right data type on every column. The header icon shows it.",
  "Add columns with conditional rules, custom formulas, or examples.",
  "Every new column is an applied step, and runs on every refresh.",
  "In lesson twelve, you'll reshape whole tables. Group by, pivot, unpivot, transpose, and turn semi structured data into a table.",
  "If this helped you, please like the video, share it with someone learning Power BI, and subscribe for the next lesson.",
 ]),
]

CHAPTERS = [
 ('cold', 'What the business wants'),
 ('title', 'Lesson goals'),
 ('types', 'Choose the right data type'),
 ('cond', 'Conditional column'),
 ('custom', 'Custom column'),
 ('examples', 'Column from examples'),
 ('choose', 'Which one to use'),
 ('exam', 'How this appears on PL-300'),
 ('mistakes', '4 common mistakes'),
 ('quiz', 'Knowledge check'),
 ('summary', 'Recap and next lesson'),
]
