# PL-300 Explained · Lesson 1 · Data to decisions
# Foundation lesson (supports V3 "Identify patterns and trends" and every report you build).
LESSON = "LESSON 01"

SEGMENTS = [
 dict(id="cold", scene="l1cold", beats=[
  "It's your first morning at Tidewell Global. A message arrives from the CEO.",
  "Sales are down this quarter. Why? And what should we do about it?",
  "Attached is a spreadsheet. Forty eight thousand rows of orders.",
  "Every row is accurate. Order number, date, product, region, quantity, price.",
  "And yet, not one of those rows answers the CEO's question.",
  "That gap, between rows of data and a decision someone can act on, is what this lesson is about.",
 ]),
 dict(id="title", scene="l1title", beats=[
  "Lesson one. Data to decisions.",
  "By the end of this lesson, you'll be able to do three things.",
  "Tell data, information, and insight apart, and explain how one becomes the next.",
  "Classify any business question as descriptive, diagnostic, predictive, or prescriptive.",
  "And see where Power BI helps at each step. No experience needed. We start from zero.",
 ]),
 dict(id="analogy", scene="l1weather", beats=[
  "Let's start with something everyone understands. The weather.",
  "A weather station records the temperature every hour. Eighty one, eighty three, ninety, ninety four. On their own, those numbers are just data. Raw facts, with no story.",
  "Now organize them. This week's average was ninety degrees, and Tuesday was the hottest day in ten years. That's information. The same facts, summarized and given context.",
  "Then someone asks, so what? A heatwave is coming, so stores in the south should stock more coolers and fans before the weekend. That's insight. It explains what the information means, and it leads to an action.",
  "Data, then information, then insight. Each step adds meaning.",
 ]),
 dict(id="define", scene="l1dik", beats=[
  "Now let's make that precise, with Tidewell's own orders.",
  "Data is raw, recorded facts. One row says: order ten thousand four hundred thirty two, two tents, Europe, March third. True, but on its own, it tells you almost nothing.",
  "Information is data that has been organized, summarized, and put in context. Group those rows by region and month, and you can see that Europe sold twelve hundred forty tents in March, down from fifteen hundred in February.",
  "Insight is the meaning behind the information, the part you can act on. Europe's tent sales fell right after the March price increase, while the other regions held steady. So the price change is the likely cause, and it's worth testing a lower spring price.",
  "Notice the pattern. Data answers nothing by itself. Information answers what. Insight answers why, and so what.",
  "As a Power BI data analyst, your job is to move people along that path, from rows, to clear information, to insight they can trust and act on.",
 ]),
 dict(id="check1", scene="l1check1", beats=[
  "Quick check. Three statements. Decide whether each one is data, information, or insight. Pause the video if you need more time.",
  "Order ten thousand four hundred thirty two. Two tents. Europe. March third.",
  "Europe sold twelve hundred forty tents in March.",
  "Sales fell after the price rise, so test a lower spring price.",
  "@PAUSE4",
  "The first is data, a single raw record. The second is information, rows summarized with context. And the third is insight, a reason, and a recommended action.",
 ]),
 dict(id="types", scene="l1types", beats=[
  "Now, the second big idea. Every business question you'll ever be asked falls into one of four types of analytics.",
  "Descriptive analytics asks: what happened? What were our sales last quarter, by region? This is the foundation, and it's where most Power BI reports live. Cards, tables, and charts that summarize the facts.",
  "Diagnostic analytics asks: why did it happen? Why did Europe drop? Here you drill down, compare, and slice the data until the cause appears. In Power BI, that means drill down, drillthrough, the decomposition tree, and the key influencers visual.",
  "Predictive analytics asks: what is likely to happen next? What will sales be next quarter? Here you use patterns in past data to estimate the future, like the forecast on a Power BI line chart. Remember, a prediction is an estimate with uncertainty, never a fact.",
  "And prescriptive analytics asks: what should we do? Which price would win back sales without hurting profit? This is the most valuable question, and the hardest. Power BI supports it by putting the evidence in front of decision makers. The decision itself is still made by people.",
 ]),
 dict(id="ladder", scene="l1ladder", beats=[
  "Put the four types on a staircase, and a pattern appears.",
  "As you climb from descriptive, to diagnostic, to predictive, to prescriptive, the value of the answer rises. But so does the difficulty.",
  "And every step stands on the one below it. You can't explain why sales fell if you can't first say, correctly, what sales were.",
  "That's why so much of this course, and so much of the exam, is about getting the descriptive layer right. Clean data, a trusted model, and correct calculations.",
 ]),
 dict(id="mistakes", scene="l1mistakes", beats=[
  "Here are four common mistakes beginners make, and how to avoid them.",
  "Mistake one: handing someone a giant table and calling it a report. That's data, not information. Summarize it, and lead with what matters.",
  "Mistake two: assuming that because two things moved together, one caused the other. Sales fell when it rained, but rain might not be the reason. Check before you claim a cause.",
  "Mistake three: presenting a forecast as if it were certain. Always show it as an estimate, and say how confident you are.",
  "Mistake four: jumping to recommendations before the numbers are trusted. If the descriptive layer is wrong, every insight built on it is wrong too.",
 ]),
 dict(id="exam", scene="l1exam", beats=[
  "So, how does this show up on the PL-300 exam?",
  "You won't be asked to recite definitions. Instead, these ideas sit behind many scenario questions.",
  "When a question says a manager wants to understand why something changed, think diagnostic, and features like drillthrough, the decomposition tree, or key influencers.",
  "When it asks to project future values, think predictive, and the forecasting options on a line chart.",
  "Reading the question type quickly is a skill that saves you time on almost every scenario.",
 ]),
 dict(id="quiz", scene="l1quiz", beats=[
  "Let's lock it in. Four Tidewell questions. Classify each one as descriptive, diagnostic, predictive, or prescriptive.",
  "One. How many orders did we ship last week?",
  "Two. Why did product returns spike in June?",
  "Three. Which customers are likely to stop buying next month?",
  "Four. Which warehouse should restock first to cut delivery delays?",
  "@PAUSE5",
  "One is descriptive: what happened. Two is diagnostic: why it happened. Three is predictive: what's likely to happen. And four is prescriptive: what we should do.",
 ]),
 dict(id="practice", scene="l1practice", beats=[
  "Here's your practice task. Think about your own job, or about Tidewell, and write four questions, one of each type.",
  "Then, next to each question, write the data you would need to answer it. You'll use that habit in every lesson that follows.",
 ]),
 dict(id="summary", scene="l1summary", beats=[
  "Let's recap.",
  "Data is raw facts. Information is data organized and given context. Insight is the meaning you can act on.",
  "Descriptive asks what happened, diagnostic asks why, predictive asks what's likely next, and prescriptive asks what to do.",
  "And every level depends on the one below it, which is why trusted data comes first.",
  "In lesson two, we'll meet the tools that make all of this possible: the Power BI ecosystem. Desktop, the service, mobile, and Microsoft Fabric.",
  "If this lesson helped you, please like the video, share it with a friend who's learning Power BI, and subscribe, so you don't miss the next one.",
 ]),
]

CHAPTERS = [
 ('cold', "The CEO's question"),
 ('title', 'Lesson goals'),
 ('analogy', 'Data, information, insight: the weather analogy'),
 ('define', 'Data vs information vs insight at Tidewell'),
 ('check1', 'Quick check'),
 ('types', 'The 4 types of analytics'),
 ('ladder', 'The analytics staircase'),
 ('mistakes', '4 common mistakes'),
 ('exam', 'How this appears on PL-300'),
 ('quiz', 'Knowledge check'),
 ('practice', 'Practice task'),
 ('summary', 'Recap and next lesson'),
]
