import type { Metadata } from "next";
import Image from "next/image";
import { SiteBackButton } from "@/components/site/back-button";
import { Container, PageHeader } from "@/components/ui/container";
import { team, teamNote } from "@/config/team";

export const metadata: Metadata = {
  title: "Our team",
  description: "The people behind Merit Guide.",
};

export default function TeamPage() {
  return (
    <>
      <Container className="pt-4"><SiteBackButton /></Container>
      <PageHeader eyebrow="The brains behind Merit Guide" title="Meet Our Team" description="The people who bring Merit Guide's vision, expertise, and commitment to life." />
      <Container className="max-w-3xl py-10 sm:py-14">
        <ul className="space-y-10">
          {team.map((m) => (
            <li key={m.name} className="overflow-hidden rounded-3xl bg-white shadow-sm ring-1 ring-border sm:flex">
              <Image src={m.photo} alt={m.photoAlt} width={640} height={800} sizes="(min-width: 640px) 288px, 100vw" className="aspect-[4/5] w-full object-cover object-top sm:w-72 sm:shrink-0" />
              <div className="p-5 sm:flex-1 sm:self-center sm:p-7">
                <h2 className="font-serif text-2xl font-semibold text-ink">{m.name}</h2>
                <p className="mt-1 text-sm font-semibold text-primary">{m.role}</p>
                <p className="mt-4 text-justify hyphens-auto text-[15px] leading-relaxed text-foreground">{m.bio}</p>
                {m.email ? <p className="mt-4 break-all text-sm text-muted-foreground">Email: <a href={`mailto:${m.email}`} className="font-semibold text-primary underline-offset-4 hover:underline">{m.email}</a></p> : null}
              </div>
            </li>
          ))}
        </ul>
        <div className="mt-10 rounded-3xl bg-primary-soft p-5 ring-1 ring-border sm:p-7">
          <p className="text-justify hyphens-auto text-[15px] leading-relaxed text-foreground">{teamNote}</p>
        </div>
      </Container>
    </>
  );
}
