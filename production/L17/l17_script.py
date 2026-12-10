# PL-300 Explained · Lesson 17 · Date tables and role-playing dimensions
# Demo: DAX DimDate, Mark as date table, OrderDate and ShipDate relationships, USERELATIONSHIP measure.
LESSON = "LESSON 17"

SEGMENTS = [
 dict(id="cold", scene="l17cold", beats=[
  "Every sale has an order date and a ship date. The manager wants revenue by month, both ways.",
  "With one date table, and the right relationships, you can answer both.",
  "In this lesson, you'll build a proper date table, mark it, and let it play two roles.",
 ]),
 dict(id="title", scene="l17title", beats=[
  "Lesson seventeen. Date tables and role playing dimensions.",
  "You'll build a date table with DAX.",
  "Mark it as the date table.",
  "And use one date table for order date and ship date.",
 ]),
 dict(id="why", scene="l17why", beats=[
  "Why not just use the dates in Sales?",
  "A date table has one row for every day, with no gaps, even on days with no sales.",
  "It holds the columns people slice by, like year and month. Write them once, and use them for every fact table.",
  "And DAX time intelligence, like year to date, needs a proper date table to work.",
 ]),
 dict(id="build", scene="l17build", beats=[
  "On the Home tab, choose New table, and write this formula.",
  "CALENDAR returns one row per day, from January first to December thirty first. ADDCOLUMNS adds Year, Month, and Month Number.",
  "Press Enter. In table view, Dim Date has three hundred and sixty five rows, one for each day of twenty twenty five.",
 ]),
 dict(id="mark", scene="l17mark", beats=[
  "Now tell Power BI this is the date table. With Dim Date selected, on Table tools, choose Mark as date table.",
  "Turn it on, and choose the Date column. It must be unique, with no blanks, and no gaps.",
  "Power BI validates the column. Now time intelligence uses this table, and the hidden auto date tables are no longer needed for it.",
 ]),
 dict(id="role", scene="l17role", beats=[
  "Now the two roles. Order date and ship date both point to Dim Date.",
  "The first relationship, on Order Date, is active. The second, on Ship Date, is saved as inactive, the dashed line.",
  "So by default, Dim Date filters sales by order date. This is what we call a role playing dimension. One table, two roles.",
 ]),
 dict(id="measure", scene="l17measure", beats=[
  "To slice by ship date instead, write a measure. Choose New measure.",
  "Revenue by Ship Date equals CALCULATE, the sum of revenue, with USERELATIONSHIP on Ship Date and Date.",
  "Inside this measure only, the ship date relationship becomes active. The model itself doesn't change.",
  "The other option is a second copy of the date table, one for each role. It's easier for report users, but adds tables. Choose by need.",
 ]),
 dict(id="exam", scene="l17exam", beats=[
  "On the exam, these are skills M one point four and M one point two.",
  "Time intelligence returns wrong results, think mark as date table.",
  "One date table, two date columns, think role playing, an inactive relationship and USERELATIONSHIP.",
  "Report users need both dates as slicers, think a separate copy of the date table.",
 ]),
 dict(id="mistakes", scene="l17mistakes", beats=[
  "Four common mistakes.",
  "One. Gaps in the date table. It must have every day.",
  "Two. Forgetting to mark it as the date table.",
  "Three. A date column with times in it. The match fails.",
  "Four. Expecting the ship date to filter, without USERELATIONSHIP.",
 ]),
 dict(id="quiz", scene="l17quiz", beats=[
  "Knowledge check. Pause and answer these four.",
  "One. Which DAX function returns one row for every day between two dates?",
  "Two. What must the date column be, to mark a date table?",
  "Three. One date table filtering both order date and ship date is called what?",
  "Four. Which function activates the ship date relationship in a measure?",
  "@PAUSE5",
  "One, CALENDAR. Two, unique and continuous. Three, a role playing dimension. And four, USERELATIONSHIP.",
 ]),
 dict(id="summary", scene="l17summary", beats=[
  "Let's recap.",
  "A date table has every day, plus the columns you slice by.",
  "Mark it as the date table, on a unique and continuous date column.",
  "One date table can play many roles, with inactive relationships and USERELATIONSHIP.",
  "Next, table and column properties. Formats, sort by column, data categories, and hierarchies.",
  "If this helped you, please like the video, share it with someone learning Power BI, and subscribe for the next lesson.",
 ]),
]

CHAPTERS = [
 ('cold', 'Order date or ship date?'),
 ('title', 'Lesson goals'),
 ('why', 'Why a date table'),
 ('build', 'Build DimDate with DAX'),
 ('mark', 'Mark as date table'),
 ('role', 'Role-playing dimensions'),
 ('measure', 'USERELATIONSHIP measure'),
 ('exam', 'How this appears on PL-300'),
 ('mistakes', '4 common mistakes'),
 ('quiz', 'Knowledge check'),
 ('summary', 'Recap and next lesson'),
]
