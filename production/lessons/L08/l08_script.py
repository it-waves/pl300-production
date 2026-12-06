# PL-300 Explained · Lesson 8 · Create and modify parameters (P1.4)
# Demo: SQL Server Express TidewellDB on a Windows runner, Power BI Desktop 2.160, Power Query Editor.
LESSON = "LESSON 08"

SEGMENTS = [
 dict(id="cold", scene="l8cold", beats=[
  "Next month, Tidewell moves its sales database to a new server. And finance only wants orders from the second half of the year.",
  "If the server name and the start date are typed inside your queries, you'll be hunting through every step to change them.",
  "Today you'll replace those hard coded values with parameters, so one change updates the whole report.",
 ]),
 dict(id="title", scene="l8title", beats=[
  "Lesson eight. Create and modify parameters.",
  "You'll create three parameters in Power Query.",
  "Use them in the source, and in a filter.",
  "And change their values from the report, without opening a single query.",
 ]),
 dict(id="what", scene="l8what", beats=[
  "A parameter is a named value that your queries can reference, instead of a fixed value.",
  "Each one has a name, an optional description, a Required setting, a type, suggested values, and a current value.",
  "Suggested values can be any value, a list of values you type in, or the values from another query.",
  "Typical uses are server and database names, folder paths, and dates or thresholds for filters.",
 ]),
 dict(id="create", scene="l8create", beats=[
  "On the Home ribbon, open Transform data. In the Power Query Editor, choose Manage Parameters, then New.",
  "The first one is Server Name. Add a description, keep Required ticked, set the type to Text, and the current value to local host, backslash, SQL Express.",
  "Choose New again for Database Name, type Text, current value Tidewell D B.",
  "And a third one, Start Date. This time the type is Date, and the current value is July first, twenty twenty five.",
  "Choose OK. The parameters appear in the Queries pane, in italics, with their current values in brackets.",
 ]),
 dict(id="filter", scene="l8filter", beats=[
  "Now use Start Date in a filter. Select the Sales query, and open the filter menu on the Order Date column.",
  "Choose Date Filters, then After.",
  "In the Filter Rows dialog, set the operator to, is after or equal to. Then open the small input type button, and switch it from Date to Parameter. Now the value list offers your date parameters. Pick Start Date, and choose OK.",
  "A new step appears, Filtered Rows. In the formula bar, Order Date is compared with Start Date, not with a fixed date.",
 ]),
 dict(id="source", scene="l8source", beats=[
  "Next, the server. Select the Source step. The formula bar shows the server and database typed in as text.",
  "Replace them with the parameter names. Sequel dot Database, open parenthesis, Server Name, comma, Database Name, close parenthesis. No quotes, because they're parameters, not text.",
  "Press Enter, then select the last step. The data is exactly the same, but now the connection comes from two parameters.",
 ]),
 dict(id="modify", scene="l8modify", beats=[
  "Close and apply. Back in the report, you don't need the Power Query Editor to change a value.",
  "Open the lower half of the Transform data button, and choose Edit parameters.",
  "The Edit Parameters dialog lists every parameter with its current value. Change Start Date to October first, twenty twenty five.",
  "Choose OK, then Apply changes, and the report reloads with the new values.",
 ]),
 dict(id="where", scene="l8where", beats=[
  "Parameters keep working after you publish.",
  "In the Power BI service, the semantic model settings have a Parameters section, so an admin can point the model at a new server, without Desktop.",
  "And if you save the report as a Power BI template, every time someone opens it, Power BI asks them for the parameter values first.",
 ]),
 dict(id="exam", scene="l8exam", beats=[
  "On the exam, this is skill one point four. Create and modify parameters.",
  "If a source moves between test and production, think parameters for the server and database.",
  "If users must pick a value when they open a template, think required parameters.",
  "And to change a value without editing queries, it's Edit parameters, or the Parameters section in the service.",
 ]),
 dict(id="mistakes", scene="l8mistakes", beats=[
  "Four common mistakes.",
  "One. Leaving the type as Any. Pick the real type, so Power Query can check the value.",
  "Two. Putting quotes around a parameter name in a formula. That turns it back into fixed text.",
  "Three. Creating a parameter, but never using it in a step. Changing it then does nothing.",
  "Four. Editing every query by hand when the server moves, instead of changing one parameter.",
 ]),
 dict(id="quiz", scene="l8quiz", beats=[
  "Knowledge check. Pause and answer these four.",
  "One. Where do you create a new parameter?",
  "Two. Which setting limits a parameter to the values in another query?",
  "Three. In the report, how do you change a parameter's current value without opening Power Query?",
  "Four. What happens when someone opens a Power BI template that uses parameters?",
  "@PAUSE5",
  "One, Manage Parameters in the Power Query Editor. Two, suggested values, from a query. Three, Transform data, then Edit parameters. And four, Power BI asks them for the parameter values.",
 ]),
 dict(id="summary", scene="l8summary", beats=[
  "Let's recap.",
  "Parameters are named values, with a type and a current value, created in Manage Parameters.",
  "Use them anywhere a step needs a value, like a server name or a filter date.",
  "Change them with Edit parameters in Desktop, or in the semantic model settings in the service.",
  "That completes masterclass two. In lesson nine, you start shaping data in Power Query, beginning with profiling, to find problems before they reach your report.",
  "If this helped you, please like the video, share it with someone learning Power BI, and subscribe for the next lesson.",
 ]),
]

CHAPTERS = [
 ('cold', 'Hard-coded values break'),
 ('title', 'Lesson goals'),
 ('what', 'What a parameter is'),
 ('create', 'Create parameters'),
 ('filter', 'Filter with a parameter'),
 ('source', 'Parameterize the source'),
 ('modify', 'Edit parameters in the report'),
 ('where', 'Parameters in the service and templates'),
 ('exam', 'How this appears on PL-300'),
 ('mistakes', '4 common mistakes'),
 ('quiz', 'Knowledge check'),
 ('summary', 'Recap and next lesson'),
]
