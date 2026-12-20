import { SiteBackButton } from "@/components/site/back-button";
import { Container, PageHeader } from "@/components/ui/container";

export function LegalPage({ title, updated, children }: { title: string; updated: string; children: React.ReactNode }) {
  return (
    <>
      <Container className="pt-4"><SiteBackButton /></Container>
      <PageHeader eyebrow="Legal" title={title} description={`Last updated ${updated}`} />
      <Container className="max-w-3xl py-10 sm:py-14">
        <div className="space-y-6 text-justify hyphens-auto text-[15px] leading-relaxed text-foreground [&_h2]:mt-8 [&_h2]:text-left [&_h2]:font-serif [&_h2]:text-xl [&_h2]:font-semibold [&_li]:ml-5 [&_li]:list-disc">
          {children}
        </div>
      </Container>
    </>
  );
}
