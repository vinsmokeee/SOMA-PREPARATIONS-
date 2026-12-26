import type { Metadata } from "next";
import Link from "next/link";
import { Accordion, AccordionContent, AccordionItem, AccordionTrigger } from "@/components/ui/accordion";
import { SiteBackButton } from "@/components/site/back-button";
import { Container, PageHeader } from "@/components/ui/container";

export const metadata: Metadata = {
  title: "Frequently asked questions",
  description: "Answers to common questions about Merit Guide and BCSE preparation.",
};

const faqs: { q: string; a: React.ReactNode }[] = [
  { q: "Is Merit Guide part of the RCSC?", a: "No. Merit Guide is an independent, private preparation platform. It is not affiliated with, endorsed by, or part of the Royal Civil Service Commission. Always confirm official information on rcsc.gov.bt." },
  { q: "What is the difference between the PE and the ME?", a: <>The Preliminary Examination (PE) is an objective-type examination common to all categories of graduates; it shortlists candidates for the Main Examination. The Main Examination (ME) includes written papers that differ by category, along with academic achievement and a viva voce. See <Link className="text-primary underline" href="/pe">PE preparation</Link> and <Link className="text-primary underline" href="/me">ME preparation</Link>.</> },
  { q: "Are Merit Guide's mock examinations the real RCSC papers?", a: "No. Merit Guide's mock examinations are practice simulations written by Merit Guide, designed to reflect the format and conditions of the BCSE. Where we present historical material, we label it clearly and only reproduce it where permitted." },
  { q: "Are AI-generated questions used?", a: "AI may help our team draft questions, but every exam question is reviewed and verified by a person before it is published. The one exception is the daily current-affairs stories and their questions, which are published automatically only when they pass our verification rules." },
  { q: "Can Merit Guide guarantee that I will pass the BCSE?", a: "No. Nobody can guarantee selection. Merit Guide helps you prepare more effectively; readiness indicators are Merit Guide estimates, not official assessments." },
  { q: "How much do packages cost?", a: <>Current prices are listed on the <Link className="text-primary underline" href="/packages">packages page</Link>. Each package states what it includes. Once a package opens, you have access until the end of that exam (PE or ME).</> },
  { q: "When do the PE and ME packages open?", a: <>The <Link className="text-primary underline" href="/packages">packages page</Link> shows the status of each package: Available, Coming soon, or Opens on a date. The ME package opens about 2 months before the PE (Preliminary Examination). When the date is reached, the package opens by itself.</> },
  { q: "What do I get for free?", a: "Free accounts get one 25-question PE test a day, with a new free test every Sunday. Premium adds full 100-question mock tests with new questions every time, unlimited practice, and, for the ME, AI marking of your written answers." },
  { q: "How does AI marking of written answers work?", a: "After you submit a written ME answer, the AI marks it against the marking criteria, gives feedback, and shows a model answer. Your ME Premium package includes 100 AI markings. AI marking is a study aid, not an official mark." },
  { q: "What happens if I use all my AI markings?", a: "Your written answers are not marked until you have more markings. Multiple-choice questions are still marked, and you can compare your written answers with the model answers. ME Premium students will be able to buy a top-up of extra AI markings from My subscription (coming soon). Written answers that were waiting are then marked first, by themselves. Top-up markings can be used until your ME Premium ends." },
  { q: "Are AI marks the same as RCSC marks?", a: "No. AI marks are Merit Guide's estimate to help you study. They are not official marks and do not predict your RCSC result." },
  { q: "Can I switch between the PE and the ME?", a: "Your home screen follows the exam you chose, and PE and ME papers stay separate. You can switch from the menu with Change exam (PE / ME)." },
  { q: "How do I pay?", a: "Choose a package, scan the payment QR code with your banking app, then enter your payment reference and upload a screenshot of the payment. Access is opened after the payment has been verified. We will never ask for your banking password or PIN." },
  { q: "Can I use Merit Guide on my phone?", a: "Yes. Merit Guide is designed to work well on smartphones, tablets and computers, including the examination interface." },
];

export default function FaqPage() {
  return (
    <>
      <Container className="pt-4"><SiteBackButton /></Container>
      <PageHeader eyebrow="FAQ" title="Frequently asked questions" />
      <Container className="max-w-3xl py-10 sm:py-14">
        <Accordion type="single" collapsible>
          {faqs.map((f, i) => (
            <AccordionItem key={f.q} value={`q${i}`}>
              <AccordionTrigger>{f.q}</AccordionTrigger>
              <AccordionContent className="text-justify hyphens-auto">{f.a}</AccordionContent>
            </AccordionItem>
          ))}
        </Accordion>
        <p className="mt-10 text-muted-foreground">
          Still have a question? <Link href="/contact" className="font-medium text-primary underline-offset-4 hover:underline">Contact us</Link>.
        </p>
      </Container>
    </>
  );
}
