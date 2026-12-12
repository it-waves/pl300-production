# PL-300 Explained · Lesson 26 · Calculation groups
# Demo: Total Revenue + Total Units; calculation group with items Current, YTD, PY; Year slicer 2025; calc-group slicer switches every measure.
LESSON = "LESSON 26"

SEGMENTS = [
 dict(id="cold", scene="l26cold", beats=[
  "Three measures. Revenue, units, and margin. Now your manager wants each one as year to date, prior year, and year over year growth.",
  "That's twelve measures to write, test, and keep in sync. Add one more measure, and it's four more.",
  "Calculation groups fix this. You write each time calculation once, and it works on any measure.",
 ]),
 dict(id="title", scene="l26title", beats=[
  "Lesson twenty six. Calculation groups.",
  "You'll see what a calculation group is.",
  "Create one in Power BI Desktop, with three calculation items.",
  "And apply it to every measure, with one slicer.",
 ]),
 dict(id="what", scene="l26what", beats=[
  "A calculation group is a special table. Each row is a calculation item.",
  "Each item contains a DAX pattern, with SELECTEDMEASURE as a placeholder.",
  "When a visual shows Total Revenue with the YTD item selected, Power BI swaps Total Revenue into SELECTEDMEASURE. With Total Units, it swaps in Total Units.",
 ]),
 dict(id="create", scene="l26create", beats=[
  "In Model view, on the Home ribbon, select Calculation group.",
  "Power BI asks to discourage implicit measures. Calculation groups only work on explicit measures, so select Yes. That's why we created Total Revenue and Total Units first.",
  "The new group gets a first item. Name it Current, with the formula SELECTEDMEASURE. It returns the measure unchanged.",
 ]),
 dict(id="items", scene="l26items", beats=[
  "Add a second item. YTD equals CALCULATE of SELECTEDMEASURE, with DATESYTD of the dates.",
  "And a third. PY equals CALCULATE of SELECTEDMEASURE, with SAMEPERIODLASTYEAR.",
  "Three items in one group. No measure names inside. That's what makes them reusable.",
  "Finally, rename the group to Time Calc, and its column to Time View, so report users see friendly names.",
 ]),
 dict(id="use", scene="l26use", beats=[
  "Now the report. A table with Month, Total Revenue and Total Units, a Year slicer on twenty twenty five, and a slicer on Time View, the calculation group column.",
  "Select YTD. Both columns change to year to date. February revenue becomes $140,735.",
  "Select PY. Both columns now show last year. January revenue is $54,448, the January twenty twenty four value.",
  "One slicer, every measure. Add a new measure tomorrow, and it gets all three, for free.",
 ]),
 dict(id="tips", scene="l26tips", beats=[
  "A few things to know.",
  "A percentage item, like year over year growth, needs a dynamic format string, so it shows as a percent, not a decimal.",
  "When two calculation groups apply at once, precedence decides which one runs first.",
  "And ISSELECTEDMEASURE lets an item skip measures where it doesn't make sense, like a year to date on a percentage.",
 ]),
 dict(id="exam", scene="l26exam", beats=[
  "On the exam, this is skill M two point eight, create calculation groups.",
  "The same time calculation for many measures, think calculation group.",
  "The placeholder inside an item, think SELECTEDMEASURE.",
  "Calculation group won't create, think discourage implicit measures, and use explicit ones.",
 ]),
 dict(id="mistakes", scene="l26mistakes", beats=[
  "Four common mistakes.",
  "One. Writing a measure name inside an item, instead of SELECTEDMEASURE.",
  "Two. Relying on implicit measures, like dragging the Revenue column into a visual.",
  "Three. Percentage items without a format string.",
  "Four. Forgetting that with no item selected, the measure shows its normal value.",
 ]),
 dict(id="quiz", scene="l26quiz", beats=[
  "Knowledge check. Pause and answer these four.",
  "One. What function stands in for the measure inside a calculation item?",
  "Two. What does Power BI turn on when you create a calculation group?",
  "Three. Three measures and four time calculations. How many calculation items do you need?",
  "Four. Two calculation groups apply at once. What decides the order?",
  "@PAUSE5",
  "One, SELECTEDMEASURE. Two, discourage implicit measures. Three, four items, in one group. And four, precedence.",
 ]),
 dict(id="summary", scene="l26summary", beats=[
  "Let's recap.",
  "A calculation group holds calculation items that apply to any measure.",
  "SELECTEDMEASURE is the placeholder. Explicit measures are required.",
  "One slicer, or a matrix column, switches every measure at once.",
  "That completes the DAX calculations. Next, faster models. Remove what you don't need, and find slow visuals with Performance Analyzer and DAX query view.",
  "If this helped you, please like the video, share it with someone learning Power BI, and subscribe for the next lesson.",
 ]),
]

CHAPTERS = [
 ('cold', 'Twelve measures or one group?'),
 ('title', 'Lesson goals'),
 ('what', 'What a calculation group is'),
 ('create', 'Create a calculation group'),
 ('items', 'YTD and PY calculation items'),
 ('use', 'One slicer, every measure'),
 ('tips', 'Format strings, precedence, ISSELECTEDMEASURE'),
 ('exam', 'How this appears on PL-300'),
 ('mistakes', '4 common mistakes'),
 ('quiz', 'Knowledge check'),
 ('summary', 'Recap and next lesson'),
]
