# PL-300 Explained · Lesson 4 · Requirements and KPIs
# Context lesson (concept; no live demo needed). Numbers computed from tidewell_sales.csv (Faker, seed 300):
# revenue 1,336,480; 1,989 orders; AOV 671.94; months >= 110K: 4 of 12 (May 169K, Jun 152K, Jul 146K, Aug 161K);
# Tents 48.3% of revenue. Targets (110K/month, AOV 700, Tents < 50%) are the stakeholder's, stated in the scenario.
LESSON = "LESSON 04"

SEGMENTS = [
 dict(id="cold", scene="l4cold", beats=[
  "Last lesson, you built a report in fifteen minutes. The sales director opened it, and said: nice. But am I doing well?",
  "The report showed what happened. It didn't show whether that was good or bad.",
  "That's the gap between building a report, and building the right report. And it starts before you open Power BI.",
 ]),
 dict(id="title", scene="l4title", beats=[
  "Lesson four. Requirements and K P Is.",
  "You'll learn the questions to ask a stakeholder before you build.",
  "How to turn vague goals into K P Is you can measure.",
  "And how to sketch the report on paper first, so you build it once.",
 ]),
 dict(id="ask", scene="l4ask", beats=[
  "Requirements start with a conversation. Here are five questions to ask, every time.",
  "One. Who will use the report? A director needs a quick answer. An analyst wants detail.",
  "Two. What decision will it support? If no decision changes, the report is decoration.",
  "Three. What does good look like? Ask for targets, or a comparison, like last year.",
  "Four. How often, and where? Every Monday morning, on a laptop, or on a phone between meetings.",
  "Five. What data exists? A great question is useless if the data to answer it doesn't exist.",
 ]),
 dict(id="answers", scene="l4answers", beats=[
  "Here's what Tidewell's sales director says.",
  "She's the main user, with her three regional managers.",
  "She decides where to spend marketing money each month.",
  "Good means one hundred ten thousand dollars in revenue every month, bigger orders, and less dependence on tents.",
  "She checks it every Monday, usually on a laptop. And the data is the sales file you already loaded.",
 ]),
 dict(id="kpi", scene="l4kpi", beats=[
  "Now, what's a K P I? It stands for key performance indicator.",
  "A metric is any number. Revenue is a metric. A K P I is a metric with a target, that tells you if you're on track.",
  "A good K P I has four parts. A clear definition, a formula, a target, and a time period.",
  "If any part is missing, people argue about the number instead of acting on it.",
 ]),
 dict(id="three", scene="l4three", beats=[
  "Let's turn her goals into three K P Is, using the real Tidewell data.",
  "K P I one. Monthly revenue, against a target of one hundred ten thousand dollars. In twenty twenty five, Tidewell hit it in four months out of twelve. May to August.",
  "K P I two. Average order value. That's revenue divided by the number of orders. The target is seven hundred dollars. The year came in at six hundred seventy two. Nearly there, but below.",
  "K P I three. Tents share of revenue. Tents divided by total revenue. The target is under fifty percent. It's forty eight point three. On track, but only just.",
  "Three numbers, each with a target. Now the director can see at a glance what needs attention.",
 ]),
 dict(id="sketch", scene="l4sketch", beats=[
  "Before opening Power BI, sketch the page. Paper, a whiteboard, anything.",
  "Across the top, the three K P Is, each with its target, so the answer comes first.",
  "Below, monthly revenue against the target line, to show the trend.",
  "Next to it, revenue by region, because the regional managers use it.",
  "And a category slicer on the side. Show the sketch to the director. A five minute review now saves a day of rebuilding later.",
 ]),
 dict(id="data", scene="l4data", beats=[
  "Last step. Check that the data can support every K P I.",
  "Monthly revenue needs Revenue and Order Date. Both are in the file.",
  "Average order value needs Revenue, and a count of Order I D. Both are there.",
  "Tents share needs Revenue and Category. Also there.",
  "But the targets aren't in the file. You'll add them as a small targets table, and learn how in the data modeling lessons. Finding that gap now is exactly the point.",
 ]),
 dict(id="exam", scene="l4exam", beats=[
  "How does this show up on the P L three hundred exam?",
  "Exam questions often start with a stakeholder. A manager wants to see something, by some date, on some device.",
  "Your job is to pick out the requirement hidden in the story. The measure, the target, the audience, and the device.",
  "Practise that habit now, and those long scenario questions become much easier.",
 ]),
 dict(id="mistakes", scene="l4mistakes", beats=[
  "Four common mistakes to avoid.",
  "One. Building before asking. You end up with a report that answers nobody's question.",
  "Two. Calling every number a K P I. Without a target, it's just a metric.",
  "Three. Vague definitions. Revenue, before or after returns? Write the formula down.",
  "Four. Ignoring the audience. A phone user can't scan a twenty column table.",
 ]),
 dict(id="quiz", scene="l4quiz", beats=[
  "Knowledge check. Four quick questions.",
  "One. Revenue is shown with no target. Is it a K P I, or a metric?",
  "Two. Which question tells you what good looks like?",
  "Three. Average order value equals revenue divided by what?",
  "Four. A K P I needs a target, but it isn't in your data. What do you do?",
  "@PAUSE5",
  "One, a metric. Two, asking for targets or a comparison. Three, the number of orders. And four, add a targets table to the model.",
 ]),
 dict(id="summary", scene="l4summary", beats=[
  "Let's recap.",
  "Ask five questions first. Who, what decision, what good looks like, how often and where, and what data exists.",
  "A K P I is a metric with a definition, a formula, a target, and a time period.",
  "Sketch the page, check the data, and only then build.",
  "Next, masterclass two begins. In lesson five, you'll connect to files, folders, and the web.",
  "If this helped you, please like the video, share it with someone learning Power BI, and subscribe for the next lesson.",
 ]),
]

CHAPTERS = [
 ('cold', 'Nice report, but am I doing well?'),
 ('title', 'Lesson goals'),
 ('ask', '5 questions to ask first'),
 ('answers', "The director's answers"),
 ('kpi', 'Metric vs KPI'),
 ('three', '3 KPIs from real data'),
 ('sketch', 'Sketch the report first'),
 ('data', 'Check the data supports each KPI'),
 ('exam', 'How this appears on PL-300'),
 ('mistakes', '4 common mistakes'),
 ('quiz', 'Knowledge check'),
 ('summary', 'Recap and next lesson'),
]
