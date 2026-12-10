# PL-300 Explained · Lesson 18 · Table and column properties
# Demo: sort Month by MonthNo, Year > Month hierarchy, currency format, summarization, data category, hide fields, Model view properties.
LESSON = "LESSON 18"

SEGMENTS = [
 dict(id="cold", scene="l18cold", beats=[
  "The months in this chart run April, August, December. Alphabetical, not in calendar order.",
  "Revenue shows no currency sign, and order IDs get summarized like numbers.",
  "The data is right. The properties are wrong. In this lesson, you'll fix all of it.",
 ]),
 dict(id="title", scene="l18title", beats=[
  "Lesson eighteen. Table and column properties.",
  "You'll set sort by column, and build a hierarchy.",
  "Set formats, summarization, and data categories.",
  "And hide the fields report builders don't need.",
 ]),
 dict(id="why", scene="l18why", beats=[
  "Why do properties matter?",
  "Every report built on this model inherits them. Set a format once in the model, and every visual uses it.",
  "So properties are part of the model design, not report decoration. They make the model easy to use, and hard to misuse.",
 ]),
 dict(id="sortby", scene="l18sortby", beats=[
  "First, the month order. In report view, a table of months sorts them as text. April, August, December.",
  "Go to table view, and select the Month column in Dim Date.",
  "On Column tools, choose Sort by column, and pick Month Number.",
  "Back in the report, the months now run January to December. The sort column must have one value for each month name.",
 ]),
 dict(id="hier", scene="l18hier", beats=[
  "Next, a hierarchy. In the Data pane, right click Year, and choose Create hierarchy.",
  "Then right click Month, choose Add to hierarchy, and pick Year Hierarchy.",
  "Now report users can drill from year down to month, in one field.",
 ]),
 dict(id="format", scene="l18format", beats=[
  "Now the Sales table. Select Revenue, and on Column tools, set the Format to Currency.",
  "Select Order ID. Power BI summarizes it by default, here with Count. An ID should never be summarized, so set it to Don't summarize.",
  "Data category tells Power BI what a column means, like a city, a country, or a web address. Maps and links use it.",
 ]),
 dict(id="hide", scene="l18hide", beats=[
  "Last, hide what report builders shouldn't use. Right click Order ID, and choose Hide.",
  "Hidden fields still work in relationships and DAX. They just stay out of the field list.",
  "In model view, the Properties pane holds the rest. Name, description, display folder, and is hidden. A good description shows up as a tooltip for every report builder.",
 ]),
 dict(id="exam", scene="l18exam", beats=[
  "On the exam, this is skill M one point one, configure table and column properties.",
  "Months in alphabetical order, think sort by column.",
  "An ID or year being summarized, think Don't summarize.",
  "Map plots the wrong place, think data category. Too many fields, think hide and display folders.",
 ]),
 dict(id="mistakes", scene="l18mistakes", beats=[
  "Four common mistakes.",
  "One. Sorting by a column with more than one value per name. Power BI refuses it.",
  "Two. Formatting in every visual, instead of once in the model.",
  "Three. Leaving keys and IDs visible, and summarized.",
  "Four. Hiding a column you still need in a slicer.",
 ]),
 dict(id="quiz", scene="l18quiz", beats=[
  "Knowledge check. Pause and answer these four.",
  "One. Month names sort alphabetically. Which property fixes it?",
  "Two. Order ID keeps getting summarized in visuals. What do you set?",
  "Three. Which property helps a map place a column of city names?",
  "Four. Can a hidden column still be used in a relationship?",
  "@PAUSE5",
  "One, sort by column. Two, summarization, set to Don't summarize. Three, data category. And four, yes.",
 ]),
 dict(id="summary", scene="l18summary", beats=[
  "Let's recap.",
  "Sort by column fixes text that has a natural order.",
  "Hierarchies let users drill down. Formats and summarization are set once, in the model.",
  "Data categories give columns meaning, and hiding keeps the field list clean.",
  "Next, your first measures, quick measures, and when to use a column, a measure, or a table.",
  "If this helped you, please like the video, share it with someone learning Power BI, and subscribe for the next lesson.",
 ]),
]

CHAPTERS = [
 ('cold', 'Wrong month order and no currency'),
 ('title', 'Lesson goals'),
 ('why', 'Why properties are model design'),
 ('sortby', 'Sort by column'),
 ('hier', 'Create a hierarchy'),
 ('format', 'Format, summarization, data category'),
 ('hide', 'Hide fields and Properties pane'),
 ('exam', 'How this appears on PL-300'),
 ('mistakes', '4 common mistakes'),
 ('quiz', 'Knowledge check'),
 ('summary', 'Recap and next lesson'),
]
