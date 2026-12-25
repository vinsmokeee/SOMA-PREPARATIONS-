"""Puts sample content into the /dev preview pages for filming. Run in the repo, build, then: git checkout src/app/dev"""
import re
def sub(s,a,b):
    assert a in s, a[:80]; return s.replace(a,b,1)
Q="Explain how the water–cement ratio affects the strength and durability of concrete. Describe two tests used on site for fresh concrete."
p='src/app/dev/exam-preview/page.tsx'; s=open(p).read()
s=sub(s,'  // ?sample=past shows real','''  const REAL: [string, string, string[]][] = [
    ["English", "Which word has the opposite meaning of “abundant”?", ["Plentiful", "Ample", "Rich", "Scarce"]],
    ["Aptitude", "Jigme walks 8 km west and then 15 km north. How far is he from his starting point in a straight line?", ["19 km", "23 km", "17 km", "7 km"]],
    ["Data Interpretation", "Which type of graph best shows the share of each mobile operator in all subscribers?", ["Distance–time graph", "Pie chart", "Scatter graph", "Line graph"]],
    ["Aptitude", "5 pens cost Nu. 75. How much do 12 such pens cost?", ["Nu. 160", "Nu. 192", "Nu. 150", "Nu. 180"]],
    ["English", "Choose one word for: “a person who travels to a holy place for religious reasons”.", ["Pilgrim", "Nomad", "Tourist", "Monk"]],
  ];
  const real = (n: number): PaperQuestion => { const r = REAL[(n - 1) % 5]; const m = mcq(n); return { ...m, section: r[0], stem: r[1], options: m.options.map((o, i) => ({ ...o, body: r[2][i] })) }; };
  // ?sample=past shows real''')
s=sub(s,'Array.from({ length: 10 }, (_, i) => mcq(i + 1)) : [written(1), written(2)]','Array.from({ length: 25 }, (_, i) => real(i + 1)) : [{ ...written(2), number: 1, marks: 20, section: "Paper III", upload_allowed: false, stem: "'+Q+'" }, { ...written(1), number: 2, marks: 5, section: "Paper III", stem: "Draw a labelled diagram of a simply supported beam with a point load at mid-span, and sketch its bending moment diagram." }]')
s=sub(s,'"PE preview examination" : "ME preview paper"','"Today’s free test" : "Mock paper: Paper III"'); open(p,'w').write(s)

p='src/app/dev/home-preview/page.tsx'; s=open(p).read()
s=s.replace('cutoff={{ year: 2026, value: 55, unit: "percent" }}','cutoff={null}')
s=sub(s,'import { Notebook, type Note }','import { PausedExams } from "@/components/student/paused-exams";\nimport { Suspense } from "react";\nimport { JustPausedNote } from "@/components/student/just-paused-note";\nimport { Notebook, type Note }')
s=sub(s,'"result-coach": (','''"paused": <PausedExams stage="PE" exams={pausedDemo} />,
    "paused-note": <><PausedExams stage="PE" exams={pausedDemo} /><Suspense fallback={null}><JustPausedNote /></Suspense></>,
    "result-full": (
      <div className="mx-auto max-w-2xl space-y-6">
        <ResultHero title="Today’s free test" score={18} max={25} correct={18} incorrect={6} unanswered={1} time="29m of 38 min" stage="PE" cutoff={null} />
        <div>
          <h2 className="mb-3 text-lg font-bold">Score by section</h2>
          <SectionBars rows={[{ name: "English", correct: 5, total: 6, accuracy: 83 }, { name: "Dzongkha", correct: 3, total: 6, accuracy: 50 }, { name: "Aptitude", correct: 6, total: 7, accuracy: 86 }, { name: "Data Interpretation", correct: 4, total: 6, accuracy: 67 }]} />
        </div>
        <CoachCard advice={coach({ sections: [
          { name: "English", total: 6, correct: 5, incorrect: 1, unanswered: 0, accuracy: 83, timeSeconds: 0 }, { name: "Dzongkha", total: 6, correct: 3, incorrect: 3, unanswered: 0, accuracy: 50, timeSeconds: 0 },
          { name: "Aptitude", total: 7, correct: 6, incorrect: 1, unanswered: 0, accuracy: 86, timeSeconds: 0 }, { name: "Data Interpretation", total: 6, correct: 4, incorrect: 1, unanswered: 1, accuracy: 67, timeSeconds: 0 },
        ], total: 25, correct: 18, wrong: 6, skipped: 1, timeUsedSeconds: 29 * 60, timeAllowedMinutes: 38, negativeMarking: 0, autoSubmitted: false })} />
        <ResultReview questions={mcqDemo()} />
        <div className="mt-6 flex flex-col gap-3 border-t border-border pt-6 sm:flex-row">
          <a href="/dashboard/pe?scores=1" className="inline-flex h-12 items-center justify-center rounded-2xl bg-white px-5 text-base font-semibold shadow-sm ring-1 ring-border hover:bg-muted">Back to menu</a>
        </div>
      </div>
    ),
    "result-coach": (''')
a,b=s.split('/** One written question for the result previews',1)
a=a.replace('"Mock test: General Paper II"','"Mock test: Paper III"').replace('score={68} max={100} correct={7} incorrect={2} unanswered={1} time="2h 40m','score={68} max={100} correct={0} incorrect={0} unanswered={0} time="2h 40m')
a=a.replace('mcqScore: 7, mcqMax: 10, writtenScore: 61, writtenMax: 90, wrong: 2, skipped: 1','mcqScore: 0, mcqMax: 0, writtenScore: 68, writtenMax: 100, wrong: 0, skipped: 0').replace('mcq_max: 10, mcq_score: 7, written_max: 90, written_score: 61','mcq_max: 0, mcq_score: 0, written_max: 100, written_score: 68').replace('Describe the role of the Bhutan Election Commission.','Compare one-way and two-way slabs.')
def r(pat,rep):
    global b
    n=re.sub(pat,lambda m:rep,b,count=1,flags=re.S); assert n!=b,pat; b=n
r(r'stem: "Discuss.*?"','stem: "'+Q+'"'); r(r'number: 11','number: 1'); r(r'section: "Section B"','section: "Long answers"')
r(r'subject: "General Paper II", topic: "Governance"','subject: "Civil Engineering", topic: "Concrete technology"')
r(r'model_answer: ".*?",\n',r'''model_answer: "The water–cement ratio is the mass of water divided by the mass of cement in the mix. When the concrete is fully compacted, a lower ratio gives higher strength, because less extra water is left to form pores as it dries. Fewer pores also mean lower permeability, so water and salts reach the steel more slowly and the concrete lasts longer. If the ratio is too low, the mix is hard to place and compact.\n\nSite tests: (1) the slump test, which checks workability with a standard cone; (2) the compacting factor test, which measures how well the concrete compacts under a standard amount of work.",
''')
r(r'\{ label: "Meaning of GNH".*?\n    \],','''{ label: "Strength", description: "Explains how extra water leaves pores and lowers strength", max_marks: 7 },
      { label: "Durability", description: "Links the ratio to permeability and protection of steel", max_marks: 6 },
      { label: "Site tests", description: "Describes two correct tests for fresh concrete", max_marks: 7 },
    ],''')
r(r'text_answer: ".*?"(?=[,\n ])',r'text_answer: "The water–cement ratio is the mass of water divided by the mass of cement. A lower ratio gives stronger concrete because less water is left to form pores. Too much water makes concrete weak.\n\nTwo site tests are the slump test, which checks workability with a cone, and the compacting factor test."')
r(r'word_count: 54','word_count: 52')
r(r'feedback: ".*?" \}','feedback: "Good: you explained why a lower ratio gives stronger concrete, and you named two correct tests. To score higher, explain durability (fewer pores protect the steel from water) and describe how each test is done." }')
a=sub(a,'export const instant = false;','export const instant = false;\nconst pausedDemo = [{ attempt_id: "99999999-0000-4000-8000-000000000001", title: "Today’s free test", stage: "PE" as const, kind: "mock", paused: true, paused_at: null, started_at: "2026-12-25T04:00:00Z", seconds_left: 2267, answered: 2 }];')
s=a+'/** One written question for the result previews'+b+'''
function mcqDemo(): ResultQuestion[] {
  const q = (n: number, subject: string, stem: string, o: string[], right: number, picked: number, explanation: string): ResultQuestion => ({ ...writtenDemo(false)[0], exam_question_id: `6d000000-0000-4000-8000-00000000000${n}`, number: n, section: subject, marks: 1, type: "mcq", stem, word_limit: null, explanation, subject, topic: null, model_answer: null, rubric: [],
    options: o.map((body, i) => ({ id: `7${n}000000-0000-4000-8000-00000000000${i}`, label: "ABCD"[i], body, is_correct: i === right })),
    answer: { ...writtenDemo(false)[0].answer!, id: `8d000000-0000-4000-8000-00000000000${n}`, selected_option_id: `7${n}000000-0000-4000-8000-00000000000${picked}`, text_answer: null, word_count: 0, is_correct: right === picked, marks_awarded: right === picked ? 1 : 0, time_spent_seconds: 48, evaluations: [] } });
  return [
    q(1, "English", "Which word has the opposite meaning of “abundant”?", ["Plentiful", "Ample", "Rich", "Scarce"], 3, 3, "Abundant means more than enough. Its opposite is scarce, which means there is very little of something."),
    q(2, "Aptitude", "Jigme walks 8 km west and then 15 km north. How far is he from his starting point in a straight line?", ["19 km", "23 km", "17 km", "7 km"], 2, 1, "The two walks make a right angle, so use Pythagoras: 8² + 15² = 64 + 225 = 289, and the square root of 289 is 17 km."),
  ];
}
'''
open(p,'w').write(s)
p='src/app/dev/analytics-preview/page.tsx'; s=open(p).read()
s=sub(s,'import { AccuracyBars }','import { AppShell, PageTitle } from "@/components/app/app-shell";\nimport { studentNav } from "@/components/app/student-nav";\nimport { AccuracyBars }')
i=s.index('    ["English communication skills"'); j=s.index('  ] as const;')
s=s[:i]+'    ["English", 48, 39],\n    ["Dzongkha", 30, 16],\n    ["Aptitude", 40, 27],\n    ["Data Interpretation", 36, 25],\n'+s[j:]
s=sub(s,'<main id="main" className="mx-auto max-w-5xl space-y-8 px-4 py-8">','<AppShell sections={studentNav(false)} user={{ name: "Pema", email: null, roleLabel: "Student" }} area="student" stage="PE" unread={3}><div className="space-y-8">')
s=sub(s,'<h1 className="font-serif text-2xl font-semibold">Analytics preview</h1>','<PageTitle title="PE scores" description="Your Preliminary Examination results: accuracy, time and progress." />')
s=sub(s,'        <ReadinessCard stage="ME" r={readiness("ME", p)} />\n','')
s=sub(s,'    </main>','    </div></AppShell>'); open(p,'w').write(s)
