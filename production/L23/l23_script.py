# PL-300 Explained · Lesson 23 · Variables, IF and SWITCH
# Demo: Margin % with VAR/RETURN, Target Met with IF, Band with SWITCH(TRUE()), in a Month table visual.
LESSON = "LESSON 23"

SEGMENTS = [
 dict(id="cold", scene="l23cold", beats=[
  "The manager wants three things. Margin percent. A yes or no for the one hundred thousand dollar target. And a band for every month. High, medium, or low.",
  "One long formula could do it. But it would repeat itself, run slower, and be hard to read.",
  "In this lesson, you'll write clean DAX with variables, IF, and SWITCH.",
 ]),
 dict(id="title", scene="l23title", beats=[
  "Lesson twenty three. Variables, IF, and SWITCH.",
  "You'll store values with VAR and RETURN.",
  "Make decisions with IF.",
  "And replace nested IFs with SWITCH TRUE.",
 ]),
 dict(id="var", scene="l23var", beats=[
  "A variable stores a value once, and lets you reuse it by name.",
  "Each VAR line names a value. RETURN gives the final result.",
  "Variables make a formula easier to read, easier to debug, and faster, because each value is calculated only once.",
  "Debugging tip. Temporarily RETURN a single variable, like Cost, to check its value in the visual.",
 ]),
 dict(id="margin", scene="l23margin", beats=[
  "Here's Margin percent with variables. VAR Rev is Total Revenue. VAR Cost is the cost of every line, with SUMX and RELATED.",
  "RETURN divides Rev minus Cost, by Rev. No repeated expressions.",
  "In the table, each month shows its margin, as a percentage.",
 ]),
 dict(id="if", scene="l23if", beats=[
  "Next, IF. Target Met equals IF Total Revenue is at least one hundred thousand, then Yes, otherwise No.",
  "IF takes a test, a value when it's true, and a value when it's false.",
  "January shows No. May, at one hundred sixty nine thousand, shows Yes.",
 ]),
 dict(id="switch", scene="l23switch", beats=[
  "For more than two outcomes, nested IFs get messy. Use SWITCH with TRUE.",
  "SWITCH TRUE checks each condition in order, and returns the result of the first one that's true. The last value is the default.",
  "So months of one hundred fifty thousand or more are High. Ninety thousand or more are Medium. Everything else is Low.",
 ]),
 dict(id="andor", scene="l23andor", beats=[
  "Sometimes one test isn't enough. Combine tests with AND and OR.",
  "Two ampersands mean AND. Both tests must be true. Two vertical bars mean OR. At least one must be true.",
  "For example, IF revenue is at least one hundred thousand, and margin is above fifty percent, then Star month.",
 ]),
 dict(id="order", scene="l23order", beats=[
  "Order matters in SWITCH.",
  "If you check ninety thousand first, May would stop there, and show Medium instead of High.",
  "Always put the strictest condition first.",
 ]),
 dict(id="exam", scene="l23exam", beats=[
  "On the exam, this is skill M two point two, create measures with variables and logic.",
  "The same expression repeated in a measure, think VAR.",
  "Several conditions, think SWITCH with TRUE.",
  "A wrong band for a high value, think condition order.",
 ]),
 dict(id="mistakes", scene="l23mistakes", beats=[
  "Four common mistakes.",
  "One. Forgetting RETURN after the variables.",
  "Two. Expecting a variable to recalculate later. It's fixed where it's defined.",
  "Three. Deep nested IFs instead of SWITCH.",
  "Four. Putting looser conditions before stricter ones.",
 ]),
 dict(id="quiz", scene="l23quiz", beats=[
  "Knowledge check. Pause and answer these four.",
  "One. Which keyword gives the final result after the variables?",
  "Two. Name one benefit of variables.",
  "Three. SWITCH with what first argument lets you test conditions?",
  "Four. What does SWITCH return if no condition is true?",
  "@PAUSE5",
  "One, RETURN. Two, they're calculated once, so the formula is faster and easier to read. Three, TRUE. And four, the default, the last value.",
 ]),
 dict(id="summary", scene="l23summary", beats=[
  "Let's recap.",
  "VAR stores a value once. RETURN gives the result.",
  "IF chooses between two results.",
  "SWITCH TRUE handles many conditions, strictest first.",
  "Next, time intelligence. Year to date, prior year, and year over year.",
  "If this helped you, please like the video, share it with someone learning Power BI, and subscribe for the next lesson.",
 ]),
]

CHAPTERS = [
 ('cold', 'Margin, target and band'),
 ('title', 'Lesson goals'),
 ('var', 'Variables: VAR and RETURN'),
 ('margin', 'Margin % with variables'),
 ('if', 'IF'),
 ('switch', 'SWITCH(TRUE())'),
 ('andor', 'AND and OR: && and ||'),
 ('order', 'Why condition order matters'),
 ('exam', 'How this appears on PL-300'),
 ('mistakes', '4 common mistakes'),
 ('quiz', 'Knowledge check'),
 ('summary', 'Recap and next lesson'),
]
