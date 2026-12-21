/** The people shown on the "Our team" page (founder's wording). Photos live in /public/team (4:5). */
export type TeamMember = { name: string; role: string; photo: string; photoAlt: string; bio: string; email?: string };

export const team: TeamMember[] = [
  {
    name: "Mr. Tashi Jigme",
    role: "Proprietor | Merit Guide",
    photo: "/team/tashi-jigme.jpg",
    photoAlt: "Mr. Tashi Jigme, Proprietor of Merit Guide",
    bio: "Mr. Tashi Jigme is the Proprietor of Merit Guide, overseeing its overall management and strategic development. A former Lieut in the RBA, he was an ICCR scholarship recipient following his BHSEC studies in 2013. In 2022, he was awarded Best Foreign Cadet in Service Subject at the IMA. He brings his experience in leadership and service to the vision and development of Merit Guide.",
    email: "jimmytashi2014@gmail.com",
  },
  {
    name: "Mr. Paul Wallace",
    role: "Chief Advisor | Merit Guide",
    photo: "/team/paul-wallace.jpg",
    photoAlt: "Mr. Paul Wallace, Chief Advisor of Merit Guide",
    bio: "Mr. Wallace provides strategic guidance and professional insight to Merit Guide, contributing to its vision, academic standards, and long-term development. His advisory role supports our team in delivering quality examination preparation and empowering Bhutanese graduates to excel in the civil service examinations.",
    email: "busdriverpaulie@hotmail.com",
  },
  {
    name: "Mr. Ken Robertson",
    role: "Head of Server Security | Merit Guide",
    photo: "/team/ken-robertson.jpg",
    photoAlt: "Mr. Ken Robertson, Head of Server Security of Merit Guide",
    bio: "Mr. Ken oversees server security and infrastructure protection at Merit Guide, focusing on safeguarding user information, maintaining system integrity, and ensuring a secure and reliable digital learning environment. He supports the platform\u2019s commitment to data protection, operational stability, and cybersecurity.",
    email: "Kenny.robertson40@live.co.uk",
  },
];

/** The note shown in its own box below the people (founder's wording; "a" added before "quality"). */
export const teamNote =
  "Behind Merit Guide is a dedicated team working across various departments, including academic research, content development, editorial and proofreading, marketing, finance, and student support. Each team member contributes their skills and expertise in maintaining the quality and reliability of Merit Guide. Together, we work towards one shared goal: making a quality online educational examination preparation platform accessible, effective, and dependable for Bhutanese graduates.";
