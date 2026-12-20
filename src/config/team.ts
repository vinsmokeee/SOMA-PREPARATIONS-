/** The people shown on the "Our team" page (founder's wording). Photos live in /public/team (4:5, about 640x800). */
export type TeamMember = { name: string; role: string; photo: string; photoAlt: string; bio: string };

export const team: TeamMember[] = [
  {
    name: "Mr. Paul Wallace",
    role: "Chief Advisor | Merit Guide",
    photo: "/team/paul-wallace.jpg",
    photoAlt: "Mr. Paul Wallace, Chief Advisor of Merit Guide",
    bio: "Mr. Wallace provides strategic guidance and professional insight to Merit Guide, contributing to its vision, academic standards, and long-term development. His advisory role supports our team in delivering quality examination preparation and empowering Bhutanese graduates to excel in the civil service examinations.",
  },
];
