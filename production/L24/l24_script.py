# PL-300 Explained · Lesson 24 · Time intelligence
# Demo: 2024 + 2025 sales, DimDate 2024-2025 marked as date table, YTD (TOTALYTD), PY (SAMEPERIODLASTYEAR), YoY % with VAR, Year slicer = 2025.
LESSON = "LESSON 24"

SEGMENTS = [
 dict(id="cold", scene="l24cold", beats=[
  "How are we doing this year so far? And compared with last year?",
  "These are the questions every manager asks. Year to date, prior year, and year over year growth.",
  "DAX has time intelligence functions that answer them in one line. In this lesson, you'll build all three.",
 ]),
 dict(id="title", scene="l24title", beats=[
  "Lesson twenty four. Time intelligence.",
  "You'll build a year to date measure.",
  "A prior year measure.",
  "And year over year growth, as a percentage.",
 ]),
 dict(id="needs", scene="l24needs", beats=[
  "Time intelligence needs two things.",
  "A proper date table, marked as the date table, with every day, no gaps. You built it in lesson seventeen, now covering two years, twenty twenty four and twenty twenty five.",
  "And a relationship from the date table to your fact table. The functions shift dates in the date table, and the filter flows to Sales.",
 ]),
 dict(id="ytd", scene="l24ytd", beats=[
  "First, year to date. YTD equals TOTALYTD of Total Revenue, over the Date column.",
  "With the Year slicer set to twenty twenty five, January's YTD is just January. February adds January and February.",
  "Each month keeps adding up, until December shows the full year.",
 ]),
 dict(id="py", scene="l24py", beats=[
  "Next, prior year. PY equals CALCULATE Total Revenue, with SAMEPERIODLASTYEAR of the dates.",
  "SAMEPERIODLASTYEAR takes the dates in the current filter, and shifts them back one year.",
  "So in the January twenty twenty five row, PY shows January twenty twenty four.",
 ]),
 dict(id="yoy", scene="l24yoy", beats=[
  "Now growth. YoY percent uses a variable for the prior year, then returns DIVIDE, current minus prior, over prior.",
  "Every month shows its growth against the same month last year.",
  "And DIVIDE keeps it safe. If there's no prior year, it returns blank instead of an error.",
 ]),
 dict(id="family", scene="l24family", beats=[
  "These functions have relatives you should know.",
  "TOTALQTD and TOTALMTD for quarter and month to date. DATESYTD inside CALCULATE does the same as TOTALYTD.",
  "DATEADD shifts by any number of days, months, quarters, or years. PARALLELPERIOD returns a whole shifted period.",
 ]),
 dict(id="exam", scene="l24exam", beats=[
  "On the exam, this is skill M two point three, implement time intelligence measures.",
  "Running total from January, think TOTALYTD or DATESYTD.",
  "Same period last year, think SAMEPERIODLASTYEAR or DATEADD minus one year.",
  "Time intelligence returns wrong numbers, think mark as date table.",
 ]),
 dict(id="mistakes", scene="l24mistakes", beats=[
  "Four common mistakes.",
  "One. Using the dates in the fact table instead of a date table.",
  "Two. A date table with gaps, or not marked.",
  "Three. Dividing by prior year without DIVIDE, and getting errors.",
  "Four. Forgetting that YTD resets every January.",
 ]),
 dict(id="quiz", scene="l24quiz", beats=[
  "Knowledge check. Pause and answer these four.",
  "One. Which function returns a year to date total in one step?",
  "Two. Which function shifts the current dates back one year?",
  "Three. What must the date table be, for time intelligence to work?",
  "Four. Why use DIVIDE for year over year growth?",
  "@PAUSE5",
  "One, TOTALYTD. Two, SAMEPERIODLASTYEAR. Three, marked as the date table, with no gaps. And four, it returns blank instead of an error when the prior year is zero.",
 ]),
 dict(id="summary", scene="l24summary", beats=[
  "Let's recap.",
  "Time intelligence needs a marked date table, related to your facts.",
  "TOTALYTD builds year to date. SAMEPERIODLASTYEAR gives the prior year.",
  "Year over year growth divides the difference by the prior year.",
  "Next, semi additive and statistical measures. Closing balances, and why SUM fails for stock.",
  "If this helped you, please like the video, share it with someone learning Power BI, and subscribe for the next lesson.",
 ]),
]

CHAPTERS = [
 ('cold', 'This year vs last year'),
 ('title', 'Lesson goals'),
 ('needs', 'What time intelligence needs'),
 ('ytd', 'Year to date: TOTALYTD'),
 ('py', 'Prior year: SAMEPERIODLASTYEAR'),
 ('yoy', 'Year-over-year growth %'),
 ('family', 'The time intelligence family'),
 ('exam', 'How this appears on PL-300'),
 ('mistakes', '4 common mistakes'),
 ('quiz', 'Knowledge check'),
 ('summary', 'Recap and next lesson'),
]
