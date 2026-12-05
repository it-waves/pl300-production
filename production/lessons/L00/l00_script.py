# PL-300 Explained · Course Intro
# Facts checked against the PL-300 study guide (skills measured as of April 20, 2026)
# and the certification page (100 minutes; passing score 700). Dec 5, 2026.
LESSON = "COURSE INTRO"

SEGMENTS = [
 dict(id="hook", scene="phook", beats=[
  "Monday morning. The leadership team of a global company sits down to review last quarter.",
  "The sales director says revenue was forty eight point two million dollars.",
  "Finance says fifty one point seven million.",
  "Marketing's spreadsheet says forty six point nine million.",
  "Same company. Same quarter. Three different answers.",
  "And nobody in the room can say which number is right, or why they disagree.",
  "Fixing that, turning scattered, messy data into one trusted answer, is the job of a Power BI data analyst.",
 ]),
 dict(id="title", scene="ptitle", beats=[
  "This is PL-300 Explained.",
  "The only course you'll need to earn the Microsoft Certified Power BI Data Analyst Associate certification, and to do the job with confidence.",
 ]),
 dict(id="what", scene="pwhat", beats=[
  "So, what does a Power BI data analyst actually do?",
  "First, you connect to data, wherever it sits. Excel files, CSV exports, databases, and cloud services.",
  "Second, you clean and shape that data with Power Query, so every column, every date, and every product name can be trusted.",
  "Third, you build a semantic model. Tables linked by relationships, with business calculations written in DAX.",
  "Fourth, you turn that model into reports that people understand at a glance, and that let them explore the data themselves.",
  "And fifth, you publish, share, and secure that work in the Power BI service, so the right people see the right data.",
  "Those five steps are the whole job. And as you're about to see, they're also the whole exam.",
 ]),
 dict(id="real", scene="preal", beats=[
  "Most of that work happens here, in Power BI Desktop. It's free, and it runs on Windows.",
  "From this start screen, you can open a blank report, or connect straight to an Excel workbook, SQL Server, and many other sources.",
  "When you open a blank report, the canvas sits in the middle. That's where your visuals go.",
  "On the right are the panes you'll use constantly: filters, visualizations, and your data.",
  "Every demonstration in this course happens in real software, just like this. Real clicks, real results, and real errors too, because knowing how to fix a problem is part of the job.",
 ]),
 dict(id="exam", scene="pexam", beats=[
  "Now, the exam itself.",
  "PL-300 earns you the Microsoft Certified Power BI Data Analyst Associate certification.",
  "You get one hundred minutes, and you need a score of seven hundred or more, out of one thousand, to pass.",
  "Most questions are scenarios. A business has a problem, and you decide what to do. That's why this course teaches judgement, not just where to click.",
  "The exam price depends on your country. And once you pass, you renew every year with a free online assessment.",
 ]),
 dict(id="domains", scene="pdomains", beats=[
  "Microsoft publishes exactly what the exam measures. This course follows the current study guide, with skills measured as of April twentieth, twenty twenty six.",
  "Prepare the data: twenty five to thirty percent. Getting data in, profiling it, cleaning it, and shaping it.",
  "Model the data: twenty five to thirty percent. Relationships, a date table, DAX calculations, and performance.",
  "Visualize and analyze the data: twenty five to thirty percent. Building reports, telling a clear story, and finding patterns and trends.",
  "And manage and secure Power BI: fifteen to twenty percent. Workspaces, sharing, refresh, and row level security.",
  "That's seventy eight skills in all. Every one of them maps to a lesson in this course, and you'll see its code on screen whenever we teach it.",
 ]),
 dict(id="new", scene="pnew", beats=[
  "The current exam also includes newer features that many older courses don't cover.",
  "Copilot in Power BI. Visual calculations. Direct Lake, from Microsoft Fabric. And knowing when a paginated report is the better choice.",
  "We cover all of them. Where a feature needs a paid licence, like Copilot, I'll tell you up front, and you'll still see it working for real.",
 ]),
 dict(id="map", scene="pmap", beats=[
  "Here's the path. Nine masterclasses, forty eight lessons, in a careful order.",
  "We start with the foundations of analytics, and with Power BI itself.",
  "Then we bring data in, and clean it with Power Query.",
  "Then we model it, and learn DAX the right way, by seeing exactly how each formula is evaluated.",
  "Next, we build reports and dashboards that tell a clear story.",
  "Then we publish, share, and secure everything in the Power BI service.",
  "And we finish with a full capstone project, and exam mastery, with practice exams.",
  "Nothing is assumed. Every new idea is explained before it's used.",
 ]),
 dict(id="story", scene="pstory", beats=[
  "And you won't learn this with random examples.",
  "You'll join Tidewell Global, a fictional company that sells outdoor and home goods in four regions.",
  "You're their new data analyst. And their data is a mess. Sales in a database, budgets in Excel, monthly files that never match, and a campaign feed nobody can open.",
  "Lesson by lesson, you'll turn that mess into one trusted, secure model, and a report the leadership team actually uses.",
  "By the final lesson, you'll present it to the board. And this time, there will be one number.",
 ]),
 dict(id="inside", scene="pinside", beats=[
  "Every lesson follows the same rhythm, so you always know where you are.",
  "It opens with a real business problem at Tidewell.",
  "Then the idea is explained simply, and then precisely, with animations that show what happens behind the scenes.",
  "For example, you'll watch exactly which rows a DAX measure can see, the moment someone clicks a slicer.",
  "Then you'll see it done in Power BI, step by step, and you'll pause and try it yourself.",
  "We'll make common mistakes on purpose, and fix them, so you'll recognize them in the exam and at work.",
  "And every lesson ends with how the exam asks about it, and a quick knowledge check.",
 ]),
 dict(id="need", scene="pneed", beats=[
  "So, what do you need?",
  "A Windows computer, and Power BI Desktop, which is free. We'll install it together in lesson three.",
  "If you use a Mac, you'll need a Windows virtual machine, because Power BI Desktop runs only on Windows.",
  "Some lessons use the Power BI service, which needs a work or school account. A free trial covers most of it, and I'll show you exactly what each step needs.",
  "No experience with Power BI, databases, or DAX is required. Just curiosity, and about one masterclass a week.",
 ]),
 dict(id="study", scene="pstudy", beats=[
  "To get the most from this course, four things.",
  "Watch the lessons in order. Each one builds on the last.",
  "Pause and practice. Watching alone won't make it stick. Doing will.",
  "Use the knowledge checks and practice exams to find your weak spots, then go back to the exact lesson that covers them.",
  "And everything you need for each lesson, the steps, the formulas, and the queries, is in that video's description.",
 ]),
 dict(id="cta", scene="pcta", beats=[
  "Lesson one starts with a simple question. What's the difference between data, information, and insight?",
  "If this course helps you, please like this video, share it with someone learning Power BI, and subscribe, so you don't miss a lesson.",
  "Let's get started.",
 ]),
]

CHAPTERS = [
 ('hook', 'Three answers to one question'),
 ('title', 'PL-300 Explained'),
 ('what', 'What a Power BI data analyst does'),
 ('real', 'Power BI Desktop'),
 ('exam', 'The PL-300 exam'),
 ('domains', 'The four skill areas'),
 ('new', "What's new in the exam"),
 ('map', 'The course path'),
 ('story', 'Your story: Tidewell Global'),
 ('inside', 'Inside every lesson'),
 ('need', 'What you need'),
 ('study', 'How to study'),
 ('cta', 'Lesson 1 and next steps'),
]
