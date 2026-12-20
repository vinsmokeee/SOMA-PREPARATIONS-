import type { Metadata } from "next";
import { notFound } from "next/navigation";
import { connection } from "next/server";
import { AppShell } from "@/components/app/app-shell";
import { StudentsView, type StudentRow } from "@/components/admin/students-view";
import { Alert } from "@/components/ui/alert";
import { Badge } from "@/components/ui/badge";
import { Button } from "@/components/ui/button";
import { Card, CardContent, CardDescription, CardHeader, CardTitle } from "@/components/ui/card";
import { Field, Input, Label, Select, Textarea } from "@/components/ui/input";
import { Table, TBody, TD, TH, THead, TR } from "@/components/ui/table";

export const metadata: Metadata = { title: "UI preview", robots: { index: false } };
export const instant = false;

const rows: StudentRow[] = [
  { id: "a1", full_name: "Pema Dorji", email: "pema@example.com", citizen_id: "11001000123", has_pe: true, has_me: false, is_team: false, created_at: "2026-11-02T00:00:00Z", total: 4 },
  { id: "b2", full_name: "Karma Wangmo", email: "karma@example.com", citizen_id: null, has_pe: false, has_me: true, is_team: false, created_at: "2026-11-09T00:00:00Z", total: 4 },
  { id: "c3", full_name: "Sonam Tenzin", email: "sonam@example.com", citizen_id: "11001000456", has_pe: false, has_me: false, is_team: false, created_at: "2026-12-01T00:00:00Z", total: 4 },
  { id: "d4", full_name: "Tashi Jigme", email: "tashi@example.com", citizen_id: null, has_pe: true, has_me: true, is_team: true, created_at: "2026-10-12T00:00:00Z", total: 4 },
];

/** Development-only sample of the shared admin / form pieces, for checking colours (SOMA_PUBLIC_DATA=fixture only). */
export default async function UiPreviewPage({ searchParams }: { searchParams: Promise<{ part?: string }> }) {
  await connection();
  if (process.env.SOMA_PUBLIC_DATA !== "fixture") notFound();
  const part = (await searchParams).part ?? "parts";
  if (part === "students") {
    return (
      <AppShell area="admin" sections={[]} user={{ name: "Admin", email: "admin@example.com", roleLabel: "Super administrator" }}>
        <StudentsView rows={rows} total={4} q="" plan="all" page={1} error={false} />
      </AppShell>
    );
  }
  return (
    <AppShell area="admin" sections={[]} user={{ name: "Admin", email: "admin@example.com", roleLabel: "Super administrator" }}>
      <div className="space-y-6">
        <div className="space-y-2">
          <Alert tone="info" title="Info">Something to know.</Alert>
          <Alert tone="success" title="Success">Saved.</Alert>
          <Alert tone="warning" title="Warning">Check this.</Alert>
          <Alert tone="danger" title="Danger">Something failed.</Alert>
        </div>
        <div className="flex flex-wrap gap-2">
          <Badge>Neutral</Badge><Badge tone="green">Green</Badge><Badge tone="solid">Solid</Badge><Badge tone="warning">Warning</Badge><Badge tone="danger">Danger</Badge><Badge tone="outline">Outline</Badge>
        </div>
        <div className="flex flex-wrap gap-2">
          <Button>Primary</Button><Button variant="secondary">Secondary</Button><Button variant="ghost">Ghost</Button><Button variant="subtle">Subtle</Button><Button variant="danger">Danger</Button><Button variant="link">Link</Button>
        </div>
        <Card>
          <CardHeader><CardTitle>Card title</CardTitle><CardDescription>Card description text</CardDescription></CardHeader>
          <CardContent className="space-y-3">
            <Field><Label htmlFor="n">Name</Label><Input id="n" placeholder="Type here" /></Field>
            <Field><Label htmlFor="s">Choice</Label><Select id="s"><option>One</option><option>Two</option></Select></Field>
            <Field><Label htmlFor="t">Notes</Label><Textarea id="t" placeholder="Write notes" /></Field>
          </CardContent>
        </Card>
        <Table>
          <THead><TR><TH>Name</TH><TH>Status</TH></TR></THead>
          <TBody><TR><TD>Row one</TD><TD>Live</TD></TR><TR><TD>Row two</TD><TD>Draft</TD></TR></TBody>
        </Table>
      </div>
    </AppShell>
  );
}
