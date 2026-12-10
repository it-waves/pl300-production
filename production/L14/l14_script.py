# PL-300 Explained · Lesson 14 · Fact and dimension tables, keys
# Demo: TidewellDB dbo.Sales in the Power Query Editor: build DimProduct with a surrogate key, then FactSales.
LESSON = "LESSON 14"

SEGMENTS = [
 dict(id="cold", scene="l14cold", beats=[
  "Here's one flat Sales table. Every row repeats the product name and the category, nearly two thousand times.",
  "It works, but it's big, slow to filter, and easy to get wrong.",
  "Power BI works best with a star schema. Facts in the middle, dimensions around them, joined by keys. Let's build one.",
 ]),
 dict(id="title", scene="l14title", beats=[
  "Lesson fourteen. Fact and dimension tables, and keys.",
  "You'll learn what a fact table and a dimension table are.",
  "Build a product dimension from the flat table.",
  "And create a key that joins them.",
 ]),
 dict(id="star", scene="l14star", beats=[
  "A fact table stores events, the things you measure. Each row is one sale, with numbers like units and revenue.",
  "Dimension tables describe those events. Who, what, where, and when. Product, customer, region, and date.",
  "The fact table holds a key for each dimension. Relationships use those keys. One row in the dimension, many rows in the fact.",
  "Facts are long and narrow. Dimensions are short and wide.",
 ]),
 dict(id="dim", scene="l14dim", beats=[
  "Start from Sales. Right click it, and choose Reference. Rename the new query, Dim Product.",
  "On the Home tab, choose Choose Columns. Clear Select All, and keep only Product and Category. Choose OK.",
  "Right click the Product header, and choose Remove Duplicates. Now there's one row per product. Thirteen rows, instead of nearly two thousand.",
 ]),
 dict(id="key", scene="l14key", beats=[
  "Every dimension needs a unique key. On the Add Column tab, open Index Column, and choose From 1.",
  "Each product gets a number. Rename the column Product Key. This is a surrogate key. A simple whole number that never changes, even if a product name does.",
  "Whole number keys are small, and fast to join.",
 ]),
 dict(id="fact", scene="l14fact", beats=[
  "Now the fact table. Right click Sales again, choose Reference, and rename it Fact Sales. Both new queries build on Sales.",
  "On the Home tab, choose Merge Queries, and match Product with Dim Product. Expand the new column, and keep only Product Key.",
  "Then remove Product and Category from Fact Sales. They belong in the dimension now.",
  "Finally, clear Enable load on Sales. It's only a staging query. The model gets one fact table and one dimension, joined by Product Key.",
 ]),
 dict(id="keys", scene="l14keys", beats=[
  "A few key words for the exam.",
  "A primary key is unique in its table, like Product Key in Dim Product.",
  "A foreign key is the same column in the fact table, where it repeats.",
  "A natural key comes from the source, like a product code. A surrogate key is one you create, like an index.",
  "And a composite key uses more than one column. Power BI relationships need a single column, so merge them into one first.",
 ]),
 dict(id="exam", scene="l14exam", beats=[
  "On the exam, these are skills three point six and three point nine.",
  "Descriptive attributes repeated on every row, think dimension table.",
  "A table of numeric events, think fact table.",
  "A relationship needs a unique column, think key. Create one with an index column.",
 ]),
 dict(id="mistakes", scene="l14mistakes", beats=[
  "Four common mistakes.",
  "One. Keeping one huge flat table. Split it into a star schema.",
  "Two. A dimension key that isn't unique. Remove duplicates first.",
  "Three. Text keys where a whole number would do.",
  "Four. Composite keys left as two columns. Combine them into one.",
 ]),
 dict(id="quiz", scene="l14quiz", beats=[
  "Knowledge check. Pause and answer these four.",
  "One. Which table type stores numeric events, like sales?",
  "Two. Which transform makes each product appear only once?",
  "Three. How do you create a surrogate key in Power Query?",
  "Four. A key that's unique in its own table is called what?",
  "@PAUSE5",
  "One, a fact table. Two, remove duplicates. Three, add an index column. And four, a primary key.",
 ]),
 dict(id="summary", scene="l14summary", beats=[
  "Let's recap.",
  "Facts hold events and numbers. Dimensions hold descriptions.",
  "Build a dimension with reference, choose columns, and remove duplicates. Add an index column as its key.",
  "Merge the key into the fact table, and remove the descriptive columns.",
  "Next, we start Masterclass four. Modeling the data, with relationships, cardinality, and filter direction.",
  "If this helped you, please like the video, share it with someone learning Power BI, and subscribe for the next lesson.",
 ]),
]

CHAPTERS = [
 ('cold', 'One flat table'),
 ('title', 'Lesson goals'),
 ('star', 'Facts, dimensions and the star schema'),
 ('dim', 'Build a product dimension'),
 ('key', 'Add a surrogate key'),
 ('fact', 'Build the fact table'),
 ('keys', 'Primary, foreign, natural, surrogate keys'),
 ('exam', 'How this appears on PL-300'),
 ('mistakes', '4 common mistakes'),
 ('quiz', 'Knowledge check'),
 ('summary', 'Recap and next lesson'),
]
