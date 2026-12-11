# PL-300 Explained · Lesson 22 · CALCULATE and context transition
# Demo: North Revenue (filter argument), All Regions Revenue (REMOVEFILTERS), % of Total (ALL), Region slicer, Products columns with and without CALCULATE.
LESSON = "LESSON 22"

SEGMENTS = [
 dict(id="cold", scene="l22cold", beats=[
  "Filter context decides what a measure sees. But what if you need to change it?",
  "North's revenue in every row, no matter the slicer. Or each month as a share of the grand total.",
  "There's one function for all of it. CALCULATE. The most important function in DAX.",
 ]),
 dict(id="title", scene="l22title", beats=[
  "Lesson twenty two. CALCULATE and context transition.",
  "You'll add, replace, and remove filters with CALCULATE.",
  "Build a percent of total measure.",
  "And see context transition, the hidden power of CALCULATE.",
 ]),
 dict(id="how", scene="l22how", beats=[
  "CALCULATE takes an expression, followed by filter arguments.",
  "It copies the current filter context, applies your filter arguments, and then evaluates the expression.",
  "A filter on a column replaces any existing filter on that same column. Filters on other columns stay.",
 ]),
 dict(id="north", scene="l22north", beats=[
  "North Rev equals CALCULATE, Total Revenue, where Region equals North.",
  "In the table, each month keeps its month filter, and CALCULATE adds Region equals North.",
  "So every row shows North's revenue for that month.",
 ]),
 dict(id="remove", scene="l22remove", beats=[
  "Now the opposite. The All Regions measure uses REMOVEFILTERS on Region.",
  "Pick North in the slicer. Total Revenue drops to North only.",
  "But All Regions ignores the slicer, because CALCULATE removed the Region filter before evaluating.",
 ]),
 dict(id="pct", scene="l22pct", beats=[
  "This powers percent of total. Divide Total Revenue by CALCULATE Total Revenue with ALL of Sales.",
  "ALL removes every filter on Sales, including the month that flows in from Dim Date.",
  "So the bottom of the fraction is always the grand total, and each month shows its share.",
 ]),
 dict(id="transition", scene="l22transition", beats=[
  "Now the hidden power. Context transition.",
  "In the Products table, a column with plain SUM of Sales Revenue shows the same grand total in every row. Row context doesn't filter anything.",
  "Wrap it in CALCULATE, and each row shows its own product's revenue.",
  "CALCULATE turns the current row into a filter. That's context transition. And every measure has an invisible CALCULATE around it.",
 ]),
 dict(id="rules", scene="l22rules", beats=[
  "Three rules to remember.",
  "One. Filter arguments replace filters on the same column, and keep the rest.",
  "Two. ALL and REMOVEFILTERS remove filters. Use them for totals and ratios.",
  "Three. CALCULATE converts row context into filter context.",
 ]),
 dict(id="exam", scene="l22exam", beats=[
  "On the exam, this is skill M two point two, use CALCULATE to manipulate filters.",
  "A measure must ignore a slicer, think REMOVEFILTERS or ALL.",
  "Percent of a grand total, think DIVIDE with CALCULATE and ALL.",
  "A column in a dimension table shows the same total in every row, think context transition.",
 ]),
 dict(id="mistakes", scene="l22mistakes", beats=[
  "Four common mistakes.",
  "One. Expecting a filter argument to add to a filter on the same column. It replaces it.",
  "Two. Using ALL on the whole table when you only meant one column.",
  "Three. Summing a fact table in a dimension column without CALCULATE.",
  "Four. Forgetting that calling a measure inside an iterator triggers context transition.",
 ]),
 dict(id="quiz", scene="l22quiz", beats=[
  "Knowledge check. Pause and answer these four.",
  "One. What does CALCULATE do before evaluating its expression?",
  "Two. Which function makes a measure ignore a Region slicer?",
  "Three. What's the denominator of a percent of total measure?",
  "Four. What is context transition?",
  "@PAUSE5",
  "One, it applies its filter arguments to the filter context. Two, REMOVEFILTERS. Three, CALCULATE with ALL. And four, turning row context into filter context.",
 ]),
 dict(id="summary", scene="l22summary", beats=[
  "Let's recap.",
  "CALCULATE changes filter context, then evaluates an expression.",
  "Filter arguments replace filters on the same column. ALL and REMOVEFILTERS remove them.",
  "Context transition turns the current row into a filter.",
  "Next, variables, IF, and SWITCH. Cleaner, faster DAX.",
  "If this helped you, please like the video, share it with someone learning Power BI, and subscribe for the next lesson.",
 ]),
]

CHAPTERS = [
 ('cold', 'Changing filter context'),
 ('title', 'Lesson goals'),
 ('how', 'How CALCULATE works'),
 ('north', 'Add a filter'),
 ('remove', 'Remove a filter: REMOVEFILTERS'),
 ('pct', 'Percent of total with ALL'),
 ('transition', 'Context transition'),
 ('rules', '3 rules to remember'),
 ('exam', 'How this appears on PL-300'),
 ('mistakes', '4 common mistakes'),
 ('quiz', 'Knowledge check'),
 ('summary', 'Recap and next lesson'),
]
