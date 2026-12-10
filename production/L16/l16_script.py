# PL-300 Explained · Lesson 16 · Relationships
# Demo: Sales, Products, RegionTargets and a DAX DimDate in Power BI Desktop model view.
LESSON = "LESSON 16"

SEGMENTS = [
 dict(id="cold", scene="l16cold", beats=[
  "A slicer on product category works perfectly. A slicer on ship date does nothing at all.",
  "The data is fine. The relationships aren't.",
  "In this lesson, you'll learn how relationships decide which filters reach which rows.",
 ]),
 dict(id="title", scene="l16title", beats=[
  "Lesson sixteen. Relationships.",
  "You'll set cardinality.",
  "Choose the cross filter direction.",
  "And use active, inactive, and many to many relationships.",
 ]),
 dict(id="card", scene="l16card", beats=[
  "Cardinality says how many rows can match on each side.",
  "One to many, or many to one, is the normal star. One product, many sales.",
  "One to one means both sides are unique. It's rare, and the two tables can often be merged.",
  "Many to many means neither side is unique. It works, but use it with care, because totals can surprise you.",
 ]),
 dict(id="dir", scene="l16dir", beats=[
  "Cross filter direction says which way filters flow.",
  "Single means the one side filters the many side. Product filters sales. That's the default, and the best choice.",
  "Both means filters also flow back, from sales to products. It can help in special cases, but it slows the model, and can create ambiguous paths.",
 ]),
 dict(id="auto", scene="l16auto", beats=[
  "Here's Tidewell in model view, after loading Sales, Products, and Region Targets.",
  "Power BI already created two relationships, because the column names match. Product, and Region.",
  "The one sits on Products and Region Targets. The many sits on Sales. And the arrow shows a single filter direction.",
 ]),
 dict(id="create", scene="l16create", beats=[
  "Now we need dates. On the Home tab, choose New table, and enter a quick calendar. Dim Date equals CALENDAR, from January first to December thirty first, twenty twenty five. We'll build a full date table in the next lesson.",
  "Open Manage relationships, and choose New relationship. For the from table, choose Sales, and select Order Date.",
  "For the to table, choose Dim Date, and select Date. Power BI fills in the cardinality, many to one, and the cross filter direction, single.",
  "Open the cardinality list to see all four options. Then the cross filter list. Single, or both. Choose Save.",
 ]),
 dict(id="inactive", scene="l16inactive", beats=[
  "Now do the same for Ship Date, to the same Date column.",
  "Power BI saves it, but it can't make it active. Only one active path can exist between two tables.",
  "In model view, the inactive relationship is a dashed line. Filters use the solid one, Order Date.",
  "To use Ship Date in a measure, you'll turn it on with USERELATIONSHIP. That's coming in the DAX masterclass.",
 ]),
 dict(id="m2m", scene="l16m2m", beats=[
  "Last, many to many.",
  "Say targets are set per region and month, but sales are per order line. Region repeats on both sides.",
  "Power BI allows a many to many relationship here. A cleaner choice is a small Region dimension, joined one to many to both tables. Now both facts share one filter.",
 ]),
 dict(id="exam", scene="l16exam", beats=[
  "On the exam, this is skill M one point three.",
  "A filter must flow from the one side to the many side, think single direction.",
  "Two date columns point to one date table, think one active and one inactive relationship.",
  "Neither column is unique, think many to many, or a bridge dimension.",
 ]),
 dict(id="mistakes", scene="l16mistakes", beats=[
  "Four common mistakes.",
  "One. Setting every relationship to both directions.",
  "Two. Expecting an inactive relationship to filter without USERELATIONSHIP.",
  "Three. Many to many where a dimension would do.",
  "Four. Trusting autodetect without checking it.",
 ]),
 dict(id="quiz", scene="l16quiz", beats=[
  "Knowledge check. Pause and answer these four.",
  "One. Products to sales is what cardinality?",
  "Two. Which cross filter direction is the default, and the best choice?",
  "Three. How does an inactive relationship look in model view?",
  "Four. Which DAX function activates an inactive relationship?",
  "@PAUSE5",
  "One, one to many. Two, single. Three, a dashed line. And four, USERELATIONSHIP.",
 ]),
 dict(id="summary", scene="l16summary", beats=[
  "Let's recap.",
  "Cardinality says how rows match. One to many is the star.",
  "Single direction is the default. Use both only when you must.",
  "One active path between two tables. Others are inactive, and dashed.",
  "Next, date tables and role playing dimensions. Order dates, ship dates, and marking a date table.",
  "If this helped you, please like the video, share it with someone learning Power BI, and subscribe for the next lesson.",
 ]),
]

CHAPTERS = [
 ('cold', 'A slicer that does nothing'),
 ('title', 'Lesson goals'),
 ('card', 'Cardinality'),
 ('dir', 'Cross-filter direction'),
 ('auto', 'Autodetected relationships'),
 ('create', 'Create a relationship'),
 ('inactive', 'Active and inactive relationships'),
 ('m2m', 'Many-to-many'),
 ('exam', 'How this appears on PL-300'),
 ('mistakes', '4 common mistakes'),
 ('quiz', 'Knowledge check'),
 ('summary', 'Recap and next lesson'),
]
