// Short motivational and educational quotes for the "Quotes" tab (founder, 7 Dec 2026).
// One quote per line. "text | author" is a saying of a named person or a text (checked against well-documented sources;
// uncertain ones were left out). A line with no author is original Merit Guide wording.
// Keep each quote short (the unit test limits the length) and never repeat a quote.
const RAW = `
Better than a thousand hollow words is one word that brings peace. | Dhammapada
Hatred is never ended by hatred, but by love. | Dhammapada
You yourself must strive. | Dhammapada
Like a solid rock, the wise are not shaken by praise or blame. | Dhammapada
The wise shape themselves. | Dhammapada
Drop by drop, a pot is filled. | Dhammapada
One day lived with wisdom beats a hundred years lived without it. | Dhammapada
The fool who knows he is a fool is already wise. | Dhammapada
You are your own master. | Dhammapada
Walk with the wise and you will become wise. | Dhammapada
Learning without thought is labour lost; thought without learning is dangerous. | Confucius
To know what you know and what you do not know is true knowledge. | Confucius
When you see someone good, think of becoming like them. | Confucius
A journey of a thousand miles begins with a single step. | Lao Tzu
Knowing others is intelligence; knowing yourself is wisdom. | Lao Tzu
We are what we repeatedly do. | Will Durant
Well done is better than well said. | Benjamin Franklin
Lost time is never found again. | Benjamin Franklin
Education is the most powerful weapon you can use to change the world. | Nelson Mandela
Dream, dream, dream. Dreams transform into thoughts, and thoughts into action. | A. P. J. Abdul Kalam
If you want to shine like the sun, first burn like the sun. | A. P. J. Abdul Kalam
Never give in: never, never, never, never. | Winston Churchill
Genius is one percent inspiration and ninety-nine percent perspiration. | Thomas Edison
Education is what remains after one has forgotten what one learned in school. | Albert Einstein
I have no special talent. I am only passionately curious. | Albert Einstein
The important thing is not to stop questioning. | Albert Einstein
One child, one teacher, one book, one pen can change the world. | Malala Yousafzai
The function of education is to teach one to think intensively and critically. | Martin Luther King Jr.
Arise, awake, and stop not till the goal is reached. | Swami Vivekananda
Nothing will ever be attempted if all possible objections must first be overcome. | Samuel Johnson
Alone we can do so little; together we can do so much. | Helen Keller
The more that you read, the more things you will know. | Dr. Seuss
Nothing great was ever achieved without enthusiasm. | Ralph Waldo Emerson
The mind is not a vessel to be filled but a fire to be kindled. | Plutarch
The unexamined life is not worth living. | Socrates
I have failed over and over again in my life, and that is why I succeed. | Michael Jordan
The best way out is always through. | Robert Frost
Ask not what your country can do for you; ask what you can do for your country. | John F. Kennedy
If you want to go far, go together. | Proverb
A small leak can sink a great ship. | Proverb
Many hands make light work. | Proverb
Slow and steady wins the race. | Proverb
A tree starts as a seed.
One page a day is a book in a year.
Small steps, taken every day, arrive far away.
Start where you are. Use what you have.
You do not need to be perfect. You need to be present.
Study a little today. Your future self will thank you.
Today's effort is tomorrow's result.
Hard work quietly builds what luck cannot.
Every expert was once a beginner.
Progress counts, however small.
Be a little better than yesterday.
Consistency beats intensity.
Ten focused minutes beat an hour of distraction.
Do the hard part first.
A plan is a promise to your future self.
Make a plan, then keep it.
Discipline is choosing what you want most over what you want now.
Show up, even on the tired days.
The best time to start was yesterday. The next best time is now.
Little by little, the pot fills.
Your habits are voting for the person you will become.
Read it. Write it. Say it. Remember it.
Understanding lasts longer than memorising.
If you can explain it simply, you know it well.
Questions are the doorway to learning.
Curiosity is the beginning of wisdom.
Learn something new every day.
A good question is half the answer.
Teach what you learn, and you will learn it twice.
Revision is where learning becomes memory.
Read the question twice. Answer it once.
Reading widely makes writing easy.
Write a little every day and your words will grow strong.
A tidy desk makes a clear mind.
Put the phone away, and the lesson stays in.
Focus is a skill. Practise it.
Turn off the noise. Turn on the focus.
One hour of full attention is worth three of half.
Sleep is part of studying.
A rested mind remembers more.
Drink water. Breathe. Begin.
Take a short break, then return with a fresh mind.
A walk can clear a crowded head.
Eat well, sleep well, study well.
Your health is the base of your success.
A calm mind solves what a worried mind cannot.
Mistakes are proof that you are trying.
A wrong answer today is a right answer tomorrow.
Learn from every mistake, and it becomes your teacher.
Failure is a lesson in disguise.
Falling is not failing. Staying down is.
Every attempt teaches something.
Do not fear the wrong answer. Fear not trying.
Check your mistakes, and they will stop repeating.
Today's weakness is tomorrow's strength, with practice.
The only real failure is giving up.
Try again. This time with what you learned.
Keep going. You are closer than you think.
Do not stop when you are tired. Stop when you are done.
You can do hard things.
It always feels hardest just before it gets easier.
Believe you can learn it, then do the work.
Your effort is never wasted.
Difficult roads often lead to beautiful places.
Courage is trying when you are afraid.
Patience and practice open every door.
Stay patient. Great things take time.
Mountains are climbed one step at a time.
A river cuts through rock, not by force but by staying.
Rain on the roof is also rain on the crops. Hard days help you grow.
Even the highest mountain begins at its foot.
The sun rises every morning. So can you.
A candle loses nothing by lighting another.
Be the student who is still learning at the end.
Do not compare your first step with someone else's tenth.
Run your own race.
Your pace is your own. Just keep moving.
Success is the sum of small efforts repeated daily.
Dreams need a date and a plan.
Set a goal. Break it down. Begin.
What you do daily matters more than what you do rarely.
Aim high, but start low and steady.
A goal without a plan is only a wish.
Write your goal down. Look at it every day.
Know why you are studying and the how will follow.
Remember why you started.
You are preparing to serve your country. That is a worthy goal.
Merit is earned by effort, not by luck.
A fair exam rewards those who prepare.
Prepare well, and let the result take care of itself.
Honest effort is its own reward.
Integrity is doing the right thing when no one is watching.
Honesty is the first page of every good career.
Serve with a clean heart and clean hands.
A public servant serves the public first.
Good service begins with good character.
Be someone people can trust.
Trust is built slowly and lost quickly.
Do your duty with care and kindness.
Humility opens more doors than pride.
Listen first. Then speak.
Respect is how a good leader begins.
Leaders serve before they lead.
A good officer is honest, fair and kind.
Fairness is the heart of public service.
Take responsibility. It is the start of leadership.
Be the person who solves problems, not the one who talks about them.
Kindness is never wasted.
A kind word costs nothing and means everything.
Help someone learn today.
Share what you know, and your knowledge multiplies.
We rise by lifting others.
Gratitude turns what we have into enough.
Thank your teachers. They carried you.
Parents sacrificed so you could study. Make it count.
Be proud of where you come from, and work for where you are going.
Bhutan's future is in the hands of its young.
The nation grows when its people learn.
Serve the Tsa-Wa-Sum with honesty and effort.
Happiness grows from contentment, kindness and purpose.
A happy country starts with educated, caring citizens.
Education is the quietest way to change a country.
Knowledge is the one treasure that grows when shared.
Books are the doors of a bigger world.
Knowledge is a lamp. Carry it forward.
A well-read mind is hard to fool.
Wisdom is knowing what to leave out.
Information is not knowledge until you use it.
Think clearly. Write clearly. Speak clearly.
Clear thinking is the root of clear writing.
Good answers come from good understanding.
Keep it short, keep it clear, keep it true.
A short answer, well made, is stronger than a long answer, lost.
In an exam, calm is a superpower.
Breathe in. Read the question. Begin.
Do the easy questions first, and let confidence build.
Do not panic over one question. There are many more.
Trust your preparation.
You have studied. Now trust yourself.
Mock tests are practice for the real day.
Every mock test makes the real exam smaller.
Practise as you will perform.
Time is the one thing you cannot buy back. Spend it on what matters.
Little time wasted becomes much time lost.
Plan your day, or your day will plan you.
The morning is a gift. Use the first hour well.
An hour before the exam is for calm, not for cramming.
Do not wait for motivation. Build a routine.
Motivation starts you. Habit keeps you.
Routine turns effort into ease.
Make learning a habit and success becomes a result.
Tiny habits build a big future.
Your future is built in your ordinary days.
One good day is a start. A hundred is a habit.
Doing it daily is the whole secret.
Keep your promises to yourself.
Your biggest competition is who you were yesterday.
Believe in the work, and the work will believe in you.
Confidence comes from preparation.
Self-belief begins with the first honest effort.
Your mind is a garden. Plant good thoughts.
Think big, start small, move daily.
Dream with open eyes.
Do not wait for a perfect day. Make today count.
Every day is a new page. Write well.
A new day, a new chance to learn.
Wake up with a purpose.
Be patient with yourself while you learn.
Be kind to yourself on hard days.
Rest is not quitting.
Rest, then rise again.
You are not behind. You are on your own path.
Doubt is normal. Keep going anyway.
Fear fades when you start.
When it feels heavy, take one small step.
Hold on. Your effort will pay off.
Winning begins with preparing.
Champions practise when no one is clapping.
Quiet effort makes loud success.
Success is quiet work, repeated.
Excellence is a habit, not an event.
Do small things with great care.
Whatever you do, do it with full attention.
Quality matters more than speed.
Neat work shows a careful mind.
Check your work. Then check it again.
Details make the difference.
Slow is fine. Stopping is not.
Better a slow step forward than a fast step back.
Never underestimate small progress.
You are capable of more than you think.
Your potential is bigger than your fear.
Ability opens doors; character keeps them open.
Talent starts the race. Effort finishes it.
Be curious, be careful, be consistent.
Learn it well, and it will serve you for life.
What you learn today can serve someone tomorrow.
An educated person is a gift to a country.
Study with purpose and the pages come alive.
Learning never ends, and that is the good news.
You are never too old to learn something new.
Every teacher was once a student, and every student can become a teacher.
A teacher plants a seed that grows for a lifetime.
Learning is a journey, not a race.
Today's lesson is tomorrow's skill.
Read a little. Think a lot.
When you read, you travel without moving.
Each book you finish makes you a bigger person.
Words are tools. Learn to use them well.
Write it down. A good memory is a short pencil.
Notes made today save hours tomorrow.
Mind maps, flashcards, practice: choose what works for you.
Test yourself. That is how memory grows strong.
Practise recalling, not only rereading.
Explain it aloud, as if teaching a friend.
Spread your study over days, and it stays for years.
Review what you learned yesterday before learning something new.
Sleep on it. Your brain keeps studying while you rest.
Study in short rounds, with short breaks.
Start with the topic you like least.
Weak topics become strong ones with attention.
Strengthen what is weak, and polish what is strong.
Past papers show you what the exam looks like.
Know the paper. Know the marks. Know the time.
Marks come from clear points, written well.
Read the marks. They tell you how much to write.
Plan your answer in one minute. Write it in ten.
A neat start and a strong ending make an answer memorable.
Hope is not a plan. Preparation is.
You will not remember how tired you were. You will remember how it ended.
When the exam is over, you will be glad you did the work.
Be proud of the effort, whatever the result.
Success is not the end of learning. It is a new beginning.
Passing is good. Understanding is better.
Today you study. Tomorrow you serve.
Behind every good officer is a student who did not give up.
Your results will thank you for your routine.
Your name will be known by your work.
Honest work is the best introduction.
Do good work and let it speak.
Turn your effort into your story.
Courage grows each time you try.
Brave people also feel fear. They simply begin.
The first step is the bravest.
You become what you practise.
Practise kindness. Practise patience. Practise focus.
The best investment is in yourself.
Nothing you learn is ever lost.
Use your time like a student who wants to win.
Own your learning. No one else can do it for you.
Hard work today means freedom tomorrow.
Make your parents proud, but above all, make yourself proud.
Respect your time and others will respect it too.
Share notes, share ideas, share the joy of learning.
Study together, grow together.
A good friend studies with you.
Choose friends who lift your focus.
Celebrate small wins. They add up.
Reward yourself after you finish, not before.
Finish what you start.
Done is better than perfect, then improve.
You cannot do everything today. Do the most important thing.
Pick one thing. Do it well.
Start before you feel ready.
Begin it. The rest will follow.
Make today better than yesterday, and tomorrow will take care of itself.
Do not give up on the day you are closest.
Stay humble, stay hungry, stay kind.
Keep learning. Keep serving. Keep going.
Merit Guide is with you, one question at a time.
Study like the exam is today, and rest like it is tomorrow.
Great marks begin with small, honest hours.
A focused hour is worth more than a distracted day.
Your notes are your own map. Keep them clear.
Read slowly the first time, quickly the second.
Understand first, memorise second.
Learn the why, and the what becomes easy.
Link new facts to what you already know.
Draw it, say it, write it: learning sticks in many ways.
Use idle minutes for a quick review.
Ask for help early. It is a sign of strength.
Questions you ask today are marks you gain tomorrow.
Make a timetable you can actually keep.
A realistic plan beats a perfect plan you drop.
Start your day with your hardest subject.
End your day by listing what you finished.
Look back each week at what you learned.
Track your progress, and you will see it grow.
Compare your scores with your own last week.
Learn from every score, high or low.
A low mark shows you where to improve.
A high mark shows you what works. Repeat it.
Weakness named is half-way to strength.
Return to what you got wrong until you get it right.
Practise the questions you avoid.
Courage is opening the book you fear.
Patience is a form of strength.
Perseverance turns hope into results.
Endurance wins where talent tires.
Steady effort outlasts sudden bursts.
Keep the fire small and steady, and it will not go out.
Be strong in the quiet hours.
The long road is walked by steady feet.
Do not count the hours. Make the hours count.
Even slow progress is progress.
You have already come so far.
Look how far you have come, then keep going.
A calm voice inside can carry you through any paper.
Quiet your worries. Open your book.
Worry steals the hour. Work gives it back.
Plan for the worst, prepare for the best.
Keep your eyes on your own paper and your mind on your own plan.
An honest mark is worth more than a borrowed one.
Never copy the answer. Learn the way to it.
Pride in honest work lasts longer than any mark.
A good name is built by many small honest acts.
Choose the right thing, even when it is hard.
Speak the truth with kindness.
Be fair to everyone, especially when it is difficult.
Public service is a promise to put others first.
Serve the people as you would want to be served.
A civil servant is a servant of the nation.
Each file you handle is a person waiting for help.
Good governance starts with good people.
Be the officer your village would be proud of.
Take your country's trust seriously.
Your effort today may one day help a whole community.
Behind each policy is a person. Remember them.
Education is the road. Service is the destination.
Think of the people you will serve when it gets hard.
Mountains and rivers are Bhutan's gift. Learning is yours to give back.
Our small country can do great things through learning.
Be proud of Bhutan, and make it proud of you.
Tradition and learning can walk together.
Respect your elders and learn from their experience.
Gratitude and effort make a good student.
Say thank you to the people who help you study.
Carry your kindness into every office you enter.
Hard work and good manners go a long way.
Courtesy costs nothing, yet opens many doors.
A smile can lighten a long day of study.
Stay cheerful. A happy mind learns better.
Laugh a little. It helps the learning stay.
Joy in learning makes it last.
Let curiosity lead, and discipline follow.
Wonder at the world, then study it.
Every subject is a window. Open it.
Knowledge grows when you use it.
Apply what you learn, and it becomes yours.
Wisdom is knowledge, practised.
Think for yourself, and think kindly.
Open your mind as you open your book.
Today is a good day to improve.
Your best study session is the next one.
Make this month your best month so far.
The future belongs to those who prepare.
Start now. Your future self is waiting.
You are one decision away from a better week.
One more question. One more page. One more day.
Do not stop. The result will come.
You are doing better than you think.
Keep your promise to yourself today.
Believe in yourself, and keep studying.
`;

export type Quote = { text: string; author: string | null };

export const QUOTES: readonly Quote[] = RAW.split("\n")
  .map((l) => l.trim())
  .filter(Boolean)
  .map((l) => {
    const i = l.lastIndexOf(" | ");
    return i === -1 ? { text: l, author: null } : { text: l.slice(0, i), author: l.slice(i + 3) };
  });
