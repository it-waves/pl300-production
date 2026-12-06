# PL-300 Explained · Lesson 9 · Profiling data (P2.1)
# Demo: TidewellDB dbo.SalesRaw (1,997 rows: 1,989 orders + 8 duplicates; 38 null regions, lower-case and
# trailing-space regions, 20 empty customers, 9 negative units, 13 missing unit prices, 7 "N/A" revenues).
LESSON = "LESSON 09"

SEGMENTS = [
 dict(id="cold", scene="l9cold", beats=[
  "The IT team sends a new extract, Sales Raw. Finance wants it in the report today.",
  "It loads without a single error. But that doesn't mean the data is right.",
  "Before you clean anything, you need to see what's wrong. That's profiling.",
 ]),
 dict(id="title", scene="l9title", beats=[
  "Lesson nine. Profiling data. This starts masterclass three, Power Query.",
  "You'll turn on the three data preview tools.",
  "Profile the whole table, not just the first thousand rows.",
  "And read each column's statistics, to find the problems hiding in your data.",
 ]),
 dict(id="tools", scene="l9tools", beats=[
  "In the Power Query Editor, open the View tab. The Data Preview group has three checkboxes.",
  "Column quality shows the percentage of valid, error, and empty values in every column.",
  "Column distribution adds a small chart, with the count of distinct and unique values.",
  "And column profile opens a panel at the bottom, with full statistics for the selected column.",
 ]),
 dict(id="sample", scene="l9sample", beats=[
  "Here's the trap. Look at the status bar. Column profiling based on top one thousand rows.",
  "By default, profiling only reads the first thousand rows. Problems further down stay invisible.",
  "Select that text, and choose Column profiling based on entire data set. Now every row counts.",
 ]),
 dict(id="quality", scene="l9quality", beats=[
  "Now read the quality bars. Most columns are one hundred percent valid.",
  "Region has empty values. Those are nulls, rows where nobody entered a region.",
  "Customer has empty values too. Here they are blank text, twenty empty strings, not nulls.",
  "Errors would appear in red, for example when a value can't be converted to the column's type. You'll fix errors in the next lesson.",
 ]),
 dict(id="distinct", scene="l9distinct", beats=[
  "Distribution tells you about duplicates. Select Order I D.",
  "Count is the number of rows. Distinct is the number of different values. And unique is how many values appear exactly once.",
  "An Order I D should appear once per order. If distinct is lower than the count, some orders are duplicated. That breaks totals, and relationships later.",
 ]),
 dict(id="profile", scene="l9profile", beats=[
  "Now the column profile for Region. There should be five regions.",
  "But the statistics say sixteen distinct values. Lower case east, and values with extra spaces at the end, are counted as different regions.",
  "Units shows a minimum below zero. A negative quantity on a sales order is a red flag.",
  "And Revenue has a text data type, with N slash A as its maximum value. That column will need a type change, and that's where errors will appear.",
 ]),
 dict(id="props", scene="l9props", beats=[
  "Column statistics change with the data type.",
  "Numbers show minimum, maximum, average, standard deviation, zeros, and even and odd counts.",
  "Text shows empty strings, and the first and last values in sort order.",
  "And the icon in each column header shows the data type. One two three for whole number, one point two for decimal, A B C for text, and a calendar for dates.",
 ]),
 dict(id="exam", scene="l9exam", beats=[
  "On the exam, this is skill two point one. Evaluate data, including data statistics and column properties.",
  "If the question asks which values are missing or invalid, think column quality.",
  "For duplicates, compare distinct and unique counts in column distribution.",
  "For minimum, maximum, and averages, it's column profile.",
  "And if the profile seems wrong, check whether it's based on the top thousand rows.",
 ]),
 dict(id="mistakes", scene="l9mistakes", beats=[
  "Four common mistakes.",
  "One. Trusting the top thousand rows. Switch to the entire data set.",
  "Two. Thinking no load errors means clean data. Nulls, blanks, and duplicates load without errors.",
  "Three. Ignoring text variations. East, lower case east, and East with a space are three different values.",
  "Four. Profiling after loading. Profile in Power Query, before the problems reach your model.",
 ]),
 dict(id="quiz", scene="l9quiz", beats=[
  "Knowledge check. Pause and answer these four.",
  "One. Which view shows the percentage of valid, error, and empty values?",
  "Two. A key column has more rows than distinct values. What does that tell you?",
  "Three. Your profile misses problems near the end of a large table. What should you change?",
  "Four. Where do you see the minimum, maximum, and average of a column?",
  "@PAUSE5",
  "One, column quality. Two, the column has duplicates. Three, profile the entire data set. And four, column profile.",
 ]),
 dict(id="summary", scene="l9summary", beats=[
  "Let's recap.",
  "Turn on column quality, column distribution, and column profile from the View tab.",
  "Profile the entire data set, not just the first thousand rows.",
  "Then read the numbers. Empties, errors, duplicates, odd values, and wrong types.",
  "In lesson ten, you'll fix every problem you found today, and resolve import errors, without losing rows.",
  "If this helped you, please like the video, share it with someone learning Power BI, and subscribe for the next lesson.",
 ]),
]

CHAPTERS = [
 ('cold', 'No errors does not mean clean'),
 ('title', 'Lesson goals'),
 ('tools', 'The three data preview tools'),
 ('sample', 'Top 1000 rows vs entire data set'),
 ('quality', 'Column quality'),
 ('distinct', 'Distinct vs unique: duplicates'),
 ('profile', 'Column profile: odd values'),
 ('props', 'Statistics and data types'),
 ('exam', 'How this appears on PL-300'),
 ('mistakes', '4 common mistakes'),
 ('quiz', 'Knowledge check'),
 ('summary', 'Recap and next lesson'),
]
