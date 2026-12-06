# PL-300 Explained · Lesson 10 · Cleaning data and resolving import errors (P2.2, P2.3)
# Demo: TidewellDB dbo.SalesRaw (problems found in Lesson 9), Power BI Desktop 2.160.
LESSON = "LESSON 10"

SEGMENTS = [
 dict(id="cold", scene="l10cold", beats=[
  "In lesson nine, profiling found the problems in Sales Raw. Missing regions, messy text, duplicate orders, negative units, and a revenue column stored as text.",
  "Today you fix every one of them, in Power Query, without deleting good rows.",
  "And you'll see what happens when errors reach the load, and how to resolve them.",
 ]),
 dict(id="title", scene="l10title", beats=[
  "Lesson ten. Cleaning data and import errors.",
  "You'll change a type and meet real errors.",
  "Find them with View errors, and replace them without losing rows.",
  "Then clean text, nulls, duplicates, and bad values, one step at a time.",
 ]),
 dict(id="types", scene="l10types", beats=[
  "Start with Revenue. Its type is text, because seven rows contain N slash A.",
  "Right click the column header, choose Change Type, then Decimal Number.",
  "Power Query converts every value it can. The seven N slash A values can't become numbers, so they turn into errors. The quality bar for Revenue now shows errors, in red.",
 ]),
 dict(id="load", scene="l10load", beats=[
  "What if you don't notice, and choose Close and Apply?",
  "The load finishes, but with a warning. One of the loaded queries contained errors. Sales Raw, one thousand nine hundred ninety seven rows loaded, seven errors.",
  "Choose View errors. Power Query creates a new query, Errors in Sales Raw, with one row for each failed row, its row number, and its original values. Now you know exactly which orders failed.",
 ]),
 dict(id="replace", scene="l10replace", beats=[
  "Back in Sales Raw, select Revenue. On the Transform tab, open the Replace Values menu, and choose Replace Errors.",
  "Type null as the value, and choose OK.",
  "The errors are gone, and the rows are still there. Their revenue is simply empty, which is honest. Removing those rows would also remove their units, products, and customers.",
 ]),
 dict(id="text", scene="l10text", beats=[
  "Next, the region names. Select Region, and open Format on the Transform tab.",
  "Trim removes spaces at the start and end. Then Capitalize Each Word turns lower case east into East.",
  "Look at row twelve. It used to say lower case east. Now it's East, and the formula bar shows the Text dot Proper function.",
 ]),
 dict(id="nulls", scene="l10nulls", beats=[
  "Now the missing regions. With Region selected, choose Replace Values.",
  "Value to find, null. Replace with, Unknown.",
  "Every order now has a region, and reports can show Unknown, instead of a blank.",
 ]),
 dict(id="dupes", scene="l10dupes", beats=[
  "Duplicates next. Select Order I D, then on the Home tab, open Remove Rows, and choose Remove Duplicates.",
  "Power Query keeps the first row for each Order I D, so the eight duplicate orders are gone. A new step, Removed Duplicates, records the change.",
 ]),
 dict(id="values", scene="l10values", beats=[
  "Finally, negative units. Select Units, and on the Transform tab, open Scientific, then Absolute Value.",
  "Every negative quantity becomes positive. But check with the business first. A negative quantity might be a return, and then it should stay negative.",
 ]),
 dict(id="steps", scene="l10steps", beats=[
  "Look at Applied Steps. Every fix is a step, in order, and it runs again on every refresh.",
  "So when IT sends tomorrow's extract, the same problems are fixed automatically.",
  "Close and Apply. This time, the load finishes with no errors.",
 ]),
 dict(id="exam", scene="l10exam", beats=[
  "On the exam, these are skills two point two and two point three.",
  "Inconsistent text, think Trim, Clean, and Capitalize.",
  "Nulls, think Replace Values.",
  "Errors after a type change, think Replace Errors to keep the rows, or Remove Errors only when the rows are useless.",
  "And for load errors, View errors shows exactly which rows failed.",
 ]),
 dict(id="mistakes", scene="l10mistakes", beats=[
  "Four common mistakes.",
  "One. Removing errors when the rest of the row is good data. Replace them instead.",
  "Two. Changing the type before cleaning the text. N slash A becomes an error.",
  "Three. Removing duplicates on the wrong column. Choose the key, like Order I D.",
  "Four. Fixing data in the report. Fix it in Power Query, so every refresh is clean.",
 ]),
 dict(id="quiz", scene="l10quiz", beats=[
  "Knowledge check. Pause and answer these four.",
  "One. A column has values with extra spaces at the end. Which transform fixes it?",
  "Two. A type change creates errors, but the rest of each row is valid. What do you do?",
  "Three. After loading, Power BI reports errors. Where do you see the failing rows?",
  "Four. How do you keep only one row per Order I D?",
  "@PAUSE5",
  "One, Trim. Two, Replace Errors. Three, View errors. And four, Remove Duplicates on Order I D.",
 ]),
 dict(id="summary", scene="l10summary", beats=[
  "Let's recap.",
  "Fix types carefully, and resolve errors with Replace Errors, so no good rows are lost.",
  "Clean text with Trim and Capitalize, fill nulls with Replace Values, and remove duplicates on the key.",
  "Every fix is a step that runs on every refresh.",
  "In lesson eleven, you'll choose the right data types, and add conditional, custom, and example based columns.",
  "If this helped you, please like the video, share it with someone learning Power BI, and subscribe for the next lesson.",
 ]),
]

CHAPTERS = [
 ('cold', 'Fix what profiling found'),
 ('title', 'Lesson goals'),
 ('types', 'Change type: errors appear'),
 ('load', 'Load errors and View errors'),
 ('replace', 'Replace Errors without losing rows'),
 ('text', 'Trim and Capitalize text'),
 ('nulls', 'Replace null values'),
 ('dupes', 'Remove duplicates'),
 ('values', 'Fix negative values'),
 ('steps', 'Applied steps run every refresh'),
 ('exam', 'How this appears on PL-300'),
 ('mistakes', '4 common mistakes'),
 ('quiz', 'Knowledge check'),
 ('summary', 'Recap and next lesson'),
]
