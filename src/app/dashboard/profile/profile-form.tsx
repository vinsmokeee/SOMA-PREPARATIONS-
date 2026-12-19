"use client";

import { useActionState, useState } from "react";
import { Alert } from "@/components/ui/alert";
import { Button } from "@/components/ui/button";
import { Field, FieldError, FieldHint, Input, Label, Select } from "@/components/ui/input";
import { DZONGKHAGS } from "@/lib/validation/profile";
import { updateProfile, type ProfileState } from "./actions";

export type ProfileValues = { fullName: string; citizenId: string; phone: string; dzongkhag: string; targetCycle: string };

export function ProfileForm({ values, cycles }: { values: ProfileValues; cycles: string[] }) {
  const [state, action, pending] = useActionState<ProfileState, FormData>(updateProfile, { status: "idle" });
  const fe = state.fieldErrors ?? {};
  // Controlled fields: after "Save" the form used to reset to the values it was built with, so the saved Dzongkhag and Exam year
  // looked unsaved (they were saved; founder, 19 Dec 2026).
  const [v, setV] = useState<ProfileValues>(values);
  const set = (k: keyof ProfileValues) => (e: { target: { value: string } }) => setV((p) => ({ ...p, [k]: e.target.value }));
  return (
    <form action={action} className="max-w-xl space-y-5" noValidate>
      {state.status === "success" ? <Alert tone="success">{state.message}</Alert> : null}
      {state.status === "error" && state.message ? <Alert tone="danger">{state.message}</Alert> : null}
      <Field>
        <Label htmlFor="fullName">Full name</Label>
        <Input id="fullName" name="fullName" value={v.fullName} onChange={set("fullName")} autoComplete="name" aria-invalid={Boolean(fe.fullName)} aria-describedby="fullName-error" />
        <FieldError id="fullName-error">{fe.fullName}</FieldError>
      </Field>
      <Field>
        <Label htmlFor="citizenId">Citizen ID number</Label>
        <Input id="citizenId" name="citizenId" inputMode="numeric" autoComplete="off" maxLength={14} value={v.citizenId} onChange={set("citizenId")} aria-invalid={Boolean(fe.citizenId)} aria-describedby="citizenId-hint citizenId-error" />
        <FieldHint id="citizenId-hint">11 digits, as on your CID card. It helps us find your account if you need support.</FieldHint>
        <FieldError id="citizenId-error">{fe.citizenId}</FieldError>
      </Field>
      <Field>
        <Label htmlFor="phone">Phone (optional)</Label>
        <Input id="phone" name="phone" type="tel" value={v.phone} onChange={set("phone")} autoComplete="tel" aria-invalid={Boolean(fe.phone)} aria-describedby="phone-hint phone-error" />
        <FieldHint id="phone-hint">Used only to help with payment or account support.</FieldHint>
        <FieldError id="phone-error">{fe.phone}</FieldError>
      </Field>
      <Field>
        <Label htmlFor="dzongkhag">Dzongkhag (optional)</Label>
        <Select id="dzongkhag" name="dzongkhag" value={v.dzongkhag} onChange={set("dzongkhag")} aria-invalid={Boolean(fe.dzongkhag)}>
          <option value="">Prefer not to say</option>
          {DZONGKHAGS.map((d) => <option key={d} value={d}>{d}</option>)}
        </Select>
        <FieldError>{fe.dzongkhag}</FieldError>
      </Field>
      <Field>
        <Label htmlFor="targetCycle">Exam year (optional)</Label>
        <Select id="targetCycle" name="targetCycle" value={v.targetCycle} onChange={set("targetCycle")}>
          <option value="">Not decided</option>
          {cycles.map((c) => <option key={c} value={c}>{c}</option>)}
        </Select>
      </Field>
      <Button type="submit" disabled={pending}>{pending ? "Saving…" : "Save profile"}</Button>
    </form>
  );
}
