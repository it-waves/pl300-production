# PL-300 Explained · Lesson 15 · Star schema and granularity
# Demo: FactSales and DimProduct from Lesson 14, loaded into Power BI Desktop (model view and table view).
LESSON = "LESSON 15"

SEGMENTS = [
 dict(id="cold", scene="l15cold", beats=[
  "Two analysts open the same data, and report two different totals.",
  "One counted orders. The other counted order lines. Neither was wrong. They just didn't agree on what one row means.",
  "That's called the grain. Get it right, and the rest of the model falls into place.",
 ]),
 dict(id="title", scene="l15title", beats=[
  "Lesson fifteen. The start of Masterclass four, modelling the data.",
  "You'll learn to name the grain of a fact table.",
  "See your star schema in model view.",
  "And understand why a star beats one flat table.",
 ]),
 dict(id="grain", scene="l15grain", beats=[
  "The grain is what one row in a fact table represents.",
  "In Fact Sales, one row is one product on one order. An order line.",
  "Declare the grain first, in one sentence. Then every column must be true at that grain. Units and revenue belong to the order line, so they fit.",
  "A monthly target doesn't fit, because it's true for a whole month. Different grain means a different fact table.",
 ]),
 dict(id="load", scene="l15load", beats=[
  "Let's load the star. In Power Query, on the Home tab, choose Close and Apply.",
  "Open model view, from the left rail. Fact Sales and Dim Product are there, already joined by a relationship line.",
  "Power BI detected it, because both tables have a Product Key column. Select the line to see its properties.",
  "From Fact Sales, Product Key, to Dim Product, Product Key. Cardinality is many to one. It's active, and the cross filter direction is single.",
 ]),
 dict(id="tables", scene="l15tables", beats=[
  "Now switch to table view, and compare the two tables.",
  "Dim Product has thirteen rows. One per product, with its category.",
  "Fact Sales has nearly two thousand rows. Each one carries the product key and the numbers, plus a few columns we can turn into more dimensions later.",
  "The descriptive text is stored once, in the dimension, instead of two thousand times.",
 ]),
 dict(id="why", scene="l15why", beats=[
  "So why does a star beat one flat table?",
  "It's smaller. Text is stored once, and the engine compresses keys and numbers very well.",
  "Filters flow one way, from each dimension into the fact. So a slicer on category filters every sale.",
  "DAX stays simple. And the model is easy to read, for you and for Copilot.",
 ]),
 dict(id="snow", scene="l15snow", beats=[
  "One more shape you'll hear about. A snowflake.",
  "That's when a dimension is split again. For example, Product points to a separate Category table.",
  "It works, but every extra hop makes filters and DAX harder. In Power BI, flatten it back into one product dimension.",
 ]),
 dict(id="exam", scene="l15exam", beats=[
  "On the exam, this is the foundation for skill area M one, design and implement a data model.",
  "One row equals one order line, think grain.",
  "Descriptions repeated on every row, think dimension.",
  "A dimension split into more tables, think snowflake. Flatten it.",
 ]),
 dict(id="mistakes", scene="l15mistakes", beats=[
  "Four common mistakes.",
  "One. Never stating the grain.",
  "Two. Mixing grains, like monthly targets, in a daily sales table.",
  "Three. Keeping text columns in the fact table.",
  "Four. Snowflaking dimensions that should be one table.",
 ]),
 dict(id="quiz", scene="l15quiz", beats=[
  "Knowledge check. Pause and answer these four.",
  "One. What do we call what one row in a fact table represents?",
  "Two. What's the grain of Fact Sales?",
  "Three. Monthly targets don't match a daily sales grain. Where do they go?",
  "Four. A dimension split into several linked tables is called what?",
  "@PAUSE5",
  "One, the grain. Two, one order line. Three, their own fact table. And four, a snowflake.",
 ]),
 dict(id="summary", scene="l15summary", beats=[
  "Let's recap.",
  "The grain is what one row means. Declare it first.",
  "Model view shows the star. Many to one, from fact to dimension.",
  "Stars are smaller, faster, and easier to use than flat or snowflaked tables.",
  "Next, relationships in depth. Cardinality, cross filter direction, and inactive relationships.",
  "If this helped you, please like the video, share it with someone learning Power BI, and subscribe for the next lesson.",
 ]),
]

CHAPTERS = [
 ('cold', 'Two totals, one dataset'),
 ('title', 'Lesson goals'),
 ('grain', 'What is the grain?'),
 ('load', 'Load the star and open model view'),
 ('tables', 'Compare fact and dimension in table view'),
 ('why', 'Why a star beats a flat table'),
 ('snow', 'Snowflake schemas'),
 ('exam', 'How this appears on PL-300'),
 ('mistakes', '4 common mistakes'),
 ('quiz', 'Knowledge check'),
 ('summary', 'Recap and next lesson'),
]
