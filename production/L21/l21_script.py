# PL-300 Explained · Lesson 21 · Filter context
# Demo: table visual (Month rows), card visual, Region slicer set to North, Filters pane for the visual.
LESSON = "LESSON 21"

SEGMENTS = [
 dict(id="cold", scene="l21cold", beats=[
  "One measure. Total Revenue equals SUM of Revenue.",
  "In the table it shows sixty two thousand. In the card, over one point three million. In the total row, the same big number.",
  "Same formula, different answers. Each cell sees different rows. That's filter context.",
 ]),
 dict(id="title", scene="l21title", beats=[
  "Lesson twenty one. Filter context.",
  "You'll see where filters come from.",
  "How they flow through relationships.",
  "And how to predict exactly which rows a measure sees.",
 ]),
 dict(id="what", scene="l21what", beats=[
  "Filter context is the set of filters active when a measure is calculated.",
  "Power BI applies those filters to the model first. Then the measure runs on whatever rows are left.",
  "Last lesson, row context meant one row at a time. Filter context decides which rows exist at all.",
 ]),
 dict(id="table", scene="l21table", beats=[
  "Here's the table visual. Month on rows, Total Revenue and Order Count as values.",
  "The January cell has a filter, Month equals January. So SUM only sees January sales.",
  "The total row has no month filter. It sees every row, so it shows the grand total.",
 ]),
 dict(id="flow", scene="l21flow", beats=[
  "But Month is in Dim Date, and Revenue is in Sales. How does the filter reach Sales?",
  "Through the relationship. The filter starts on the one side, Dim Date, and flows down to the many side, Sales.",
  "That's why the direction of your relationships matters. Filters follow the arrows.",
 ]),
 dict(id="card", scene="l21card", beats=[
  "Now a card with the same Total Revenue measure.",
  "A card has no rows or columns, so there's no month filter. It shows the total for everything.",
 ]),
 dict(id="slicer", scene="l21slicer", beats=[
  "Add a slicer on Region, and pick North.",
  "Now every visual on the page adds Region equals North to its filter context.",
  "The card drops to North's revenue. And in the table, each month shows North only. The filters combine.",
 ]),
 dict(id="sources", scene="l21sources", beats=[
  "So where can filters come from?",
  "The rows and columns of the visual. Slicers. Cross filtering from other visuals.",
  "And the Filters pane, at three levels. On this visual, on this page, and on all pages.",
  "Select the table, and the Filters pane shows the fields filtering this visual.",
 ]),
 dict(id="predict", scene="l21predict", beats=[
  "Here's the method to predict any number.",
  "Step one. List every filter on the cell. Row, column, slicers, and the Filters pane.",
  "Step two. Let them flow through the relationships to the fact table.",
  "Step three. Run the measure on the rows that are left. That's your answer.",
 ]),
 dict(id="exam", scene="l21exam", beats=[
  "On the exam, filter context sits under the DAX skills, and it explains most tricky questions.",
  "A total row that doesn't match the sum you expect, think filter context.",
  "A slicer that doesn't affect a visual, think relationships and filter direction.",
  "A card showing a different number than the table, think missing row filters.",
 ]),
 dict(id="mistakes", scene="l21mistakes", beats=[
  "Four common mistakes.",
  "One. Thinking a measure has one fixed value. It's recalculated for every cell.",
  "Two. Forgetting that slicers filter every visual on the page.",
  "Three. Expecting filters to flow against the relationship direction.",
  "Four. Ignoring the Filters pane, where hidden filters often sit.",
 ]),
 dict(id="quiz", scene="l21quiz", beats=[
  "Knowledge check. Pause and answer these four.",
  "One. A table cell for March. What filter is on it?",
  "Two. Why does the total row show the grand total?",
  "Three. Filters flow from which side of a relationship to which?",
  "Four. Name the three levels of the Filters pane.",
  "@PAUSE5",
  "One, Month equals March. Two, it has no month filter. Three, from the one side to the many side. And four, visual, page, and all pages.",
 ]),
 dict(id="summary", scene="l21summary", beats=[
  "Let's recap.",
  "Filter context is the set of filters on each cell. It decides which rows a measure sees.",
  "Filters come from the visual, slicers, cross filtering, and the Filters pane.",
  "They flow through relationships, from the one side to the many side.",
  "Next, CALCULATE. The function that changes filter context.",
  "If this helped you, please like the video, share it with someone learning Power BI, and subscribe for the next lesson.",
 ]),
]

CHAPTERS = [
 ('cold', 'One measure, three answers'),
 ('title', 'Lesson goals'),
 ('what', 'What filter context is'),
 ('table', 'Filters from rows and totals'),
 ('flow', 'Filters flow through relationships'),
 ('card', 'A card has no row filters'),
 ('slicer', 'Slicers add filters'),
 ('sources', 'Where filters come from'),
 ('predict', 'Predict any number in 3 steps'),
 ('exam', 'How this appears on PL-300'),
 ('mistakes', '4 common mistakes'),
 ('quiz', 'Knowledge check'),
 ('summary', 'Recap and next lesson'),
]
