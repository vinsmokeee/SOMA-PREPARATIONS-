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
];
